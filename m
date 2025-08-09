From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.st-pages: init at 1.0.1
Date: Sat, 09 Aug 2025 14:49:16 +0000
Message-ID: <432281.rc2264791081@nixpkgs.nixlore.dev>
In-Reply-To: <432281.patch.1cbb00d98693@nixpkgs.nixlore.dev>
References: <432281@nixpkgs.nixlore.dev> <432281.patch.1cbb00d98693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432281#discussion_r2264791081
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/st-pages/default.nix b/pkgs/development/python-modules/st-pages/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An experimental version of Streamlit Multi-Page Apps";
> +    homepage = "https://github.com/blackary/st_pages";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];
> +  };

```suggestion
  meta = {
    description = "An experimental version of Streamlit Multi-Page Apps";
    homepage = "https://github.com/blackary/st_pages";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
  };
```
