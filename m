From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch-cli: init at 5.0.1
Date: Fri, 20 Mar 2026 14:19:19 +0000
Message-ID: <500302.rc2966040256@nixpkgs.nixlore.dev>
In-Reply-To: <500302.patch.34051069ac5c@nixpkgs.nixlore.dev>
References: <500302@nixpkgs.nixlore.dev> <500302.patch.34051069ac5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500302#discussion_r2966040256
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cc-switch-cli";
> +  version = "5.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SaladDay";
> +    repo = "cc-switch-cli";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
