From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Fri, 21 Nov 2025 21:13:23 +0000
Message-ID: <458544.rc2550973190@nixpkgs.nixlore.dev>
In-Reply-To: <458544.rc2550964801@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev> <458544.rc2550964801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#discussion_r2550973190
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -8,23 +8,33 @@
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-HPPDsvWEFfh/GNMUPiVjQr28YBBs2DACBGM3cxo5Nx4=";
> +    hash = "sha256-jNQnqiIZHSAzL/6m7AGxGuhFvlOZZLATbm5MX9aReaw=";
>    };
>  
> +  patches = [
> +    ./notebook_test.patch
> +    ./shebang.patch

These are actually temporary. The `notebook_test` diff is already in upstream's `main`, and the other one has been approved and will be merged soon. I pushed to see if it would build in CI, but sadly it didn't help... 😓

I'll remove these two soon, when the next tag is available.

Edit: next tag (0.42.3) is available but does not include the changes needed. Waiting for 0.42.4 or later. Should be in a day or two.

Edit: updated to 0.43.1 and removed patches. Resolving conversation
