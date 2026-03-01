From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask-cli: 0.12.8 -> 0.12.9, versionCheckHook, finalAttrs
Date: Sun, 01 Mar 2026 15:21:56 +0000
Message-ID: <493394.rc2869238121@nixpkgs.nixlore.dev>
In-Reply-To: <493394.patch.189780ebb51c@nixpkgs.nixlore.dev>
References: <493394@nixpkgs.nixlore.dev> <493394.patch.189780ebb51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493394#discussion_r2869238121
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
> @@ -2,25 +2,32 @@
> [...]
> +  version = "0.12.9";
>  
>    src = fetchFromGitHub {
>      owner = "emacs-eask";
>      repo = "cli";
> -    rev = version;
> -    hash = "sha256-eH46NlHQs+OVbc3WVUKHQGgXi9rvFMTrbd3UB8WCB6k=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
