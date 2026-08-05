From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 05 Aug 2026 10:46:25 +0000
Message-ID: <546792.rc3719926114@nixpkgs.nixlore.dev>
In-Reply-To: <546792.patch.004056d165e3@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev> <546792.patch.004056d165e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#discussion_r3719926114
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  passthru = {
> +    runtimeDeps = [
> +      nix
> +      nix-eval-jobs
> +      nix-output-monitor
> +      git
> +      net-tools

This was left in by mistake, my bad; I've removed it now in samestep/npb@fe59ce19dce823b608932cf3feb39e29fdaa0694:

```suggestion
```
