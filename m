From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whosthere: init at 0.2.1
Date: Sat, 24 Jan 2026 11:38:53 +0000
Message-ID: <483331.rc2724068920@nixpkgs.nixlore.dev>
In-Reply-To: <483331.patch.1d22eb4b227c@nixpkgs.nixlore.dev>
References: <483331@nixpkgs.nixlore.dev> <483331.patch.1d22eb4b227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483331#discussion_r2724068920
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whosthere/package.nix b/pkgs/by-name/wh/whosthere/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "whosthere";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ramonvermeulen";
> +    repo = "whosthere";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
