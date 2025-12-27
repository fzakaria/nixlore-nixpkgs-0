From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rime-flypy: init at 20240827
Date: Sat, 27 Dec 2025 12:52:27 +0000
Message-ID: <474482.rc2649125470@nixpkgs.nixlore.dev>
In-Reply-To: <474482@nixpkgs.nixlore.dev>
References: <474482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474482#discussion_r2649125470
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-flypy/package.nix b/pkgs/by-name/ri/rime-flypy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "20240827";
> +  srcs = [
> +    (fetchFromGitHub {
> +      owner = "rime";
> +      repo = "rime-prelude";
> +      name = "prelude";
> +      rev = "3c602fdb0dcca7825103e281efc50ef7580f99ec";
> +      sha256 = "R9sxeCe1e2A3pn//iGwRr3eTTpgxprjEEjlo15/O19c=";

```suggestion
      hash = "sha256-R9sxeCe1e2A3pn//iGwRr3eTTpgxprjEEjlo15/O19c=";
```
