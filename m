From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.2.2 -> 0.3.4
Date: Sun, 07 Sep 2025 12:40:25 +0000
Message-ID: <440896.rc2328667909@nixpkgs.nixlore.dev>
In-Reply-To: <440896.patch.60a2ff82dbdb@nixpkgs.nixlore.dev>
References: <440896@nixpkgs.nixlore.dev> <440896.patch.60a2ff82dbdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440896#discussion_r2328667909
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -3,25 +3,33 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-ykNgtHtH+PPCycRn9j1lc8UIEHqYj54l0MTeVz6OhsQ=";
> +    hash = "sha256-nlDXWAfFmhRwfZ46knUeF5ar6huPFLJ5wSxcts4bjfM=";
>    };
>  
>    patches = [
>      # FIXME: remove once https://github.com/google-gemini/gemini-cli/pull/5336 is merged
> +    # FIXME: PR is merged though package is failing without the patch

This patch can be removed after version 0.4.0 has finished its preview process. Upstream chose not to merge it into any of the 0.3 release branches.
