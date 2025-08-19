From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Tue, 19 Aug 2025 18:53:57 +0000
Message-ID: <435004.rc2286076629@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286076629
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio-plot/package.nix b/pkgs/by-name/fi/fio-plot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Create charts from FIO storage benchmark tool output";
> +    homepage = "https://github.com/louwrentius/fio-plot";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ johnrichardrinehart ];
> +  };

```suggestion
  meta = {
    description = "Create charts from FIO storage benchmark tool output";
    homepage = "https://github.com/louwrentius/fio-plot";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ johnrichardrinehart ];
  };
```
