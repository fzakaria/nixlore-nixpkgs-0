From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-ssb: init at 6.0.8
Date: Thu, 09 Oct 2025 18:59:11 +0000
Message-ID: <450392.rc2417704021@nixpkgs.nixlore.dev>
In-Reply-To: <450392.patch.f4f95ba98ac5@nixpkgs.nixlore.dev>
References: <450392@nixpkgs.nixlore.dev> <450392.patch.f4f95ba98ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450392#discussion_r2417704021
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/ice-ssb/package.nix b/pkgs/by-name/ic/ice-ssb/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    beautifulsoup4
> +    pygobject3
> +    lxml
> +    requests
> +  ];
> +
> +  sourceRoot = ".";

Not sure if this is needed.
