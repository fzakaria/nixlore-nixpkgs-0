From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl-tui: init at 2026.3.13
Date: Mon, 13 Jul 2026 17:48:05 +0000
Message-ID: <541191.rc3572904854@nixpkgs.nixlore.dev>
In-Reply-To: <541191.patch.849d483b8976@nixpkgs.nixlore.dev>
References: <541191@nixpkgs.nixlore.dev> <541191.patch.849d483b8976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541191#discussion_r3572904854
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batctl-tui/package.nix b/pkgs/by-name/ba/batctl-tui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "2026.3.13";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Ooooze";
> +    repo = "batctl";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
nit
