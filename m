From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manpages-l10n: init at 4.30.2
Date: Wed, 03 Jun 2026 03:31:04 +0000
Message-ID: <527380.rc3345736890@nixpkgs.nixlore.dev>
In-Reply-To: <527380.patch.7f6f73d6f704@nixpkgs.nixlore.dev>
References: <527380@nixpkgs.nixlore.dev> <527380.patch.7f6f73d6f704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527380#discussion_r3345736890
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manpages-l10n/package.nix b/pkgs/by-name/ma/manpages-l10n/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "4.30.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "manpages-l10n-team";
> +    repo = "manpages-l10n";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-M1Br3+S6UEQUKV3kZOvkMat53khzdObQyTYX+E+lmtM=";

```suggestion
    hash = "sha256-M1Br3+S6UEQUKV3kZOvkMat53khzdObQyTYX+E+lmtM=";
```
