From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-notifier: init at 0-unstable-2026-02-07
Date: Tue, 10 Feb 2026 01:36:04 +0000
Message-ID: <488260.rc2785348569@nixpkgs.nixlore.dev>
In-Reply-To: <488260.patch.5abac96cee2a@nixpkgs.nixlore.dev>
References: <488260@nixpkgs.nixlore.dev> <488260.patch.5abac96cee2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488260#discussion_r2785348569
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit-notifier/package.nix b/pkgs/by-name/co/commit-notifier/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "commit-notifier";
> +  version = "0-unstable-2026-02-07";
> +  src = fetchFromGitHub {
> +    owner = "linyinfeng";
> +    repo = "commit-notifier";
> +    rev = "93ad526940c60d3a7be65239e6ff8604ce8c6e17";
> +    sha256 = "sha256-2U1Pp6v68fAxG6pVztHvCGe8FP714o9V2WQFMSmChBQ=";

```suggestion
    hash = "sha256-2U1Pp6v68fAxG6pVztHvCGe8FP714o9V2WQFMSmChBQ=";
```
