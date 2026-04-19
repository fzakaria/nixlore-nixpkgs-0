From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Sun, 19 Apr 2026 13:20:00 +0000
Message-ID: <470035.rc3106885032@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r3106885032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,325 @@
> [...]
> +
> +  inherit src version commitDate;
> +
> +  outputs = [
> +    "out"
> +    "lib"
> +    "dev"
> +    "python"

```suggestion
    "python"
    # Not adding (conditionally) a "man" output here to avoid complexity in the
    # wrapper, that is not worth it for a few Kb.
```
