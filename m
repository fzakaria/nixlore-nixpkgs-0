From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: 4.22.0-202605222050 -> 5.0.0-202610271435
Date: Tue, 10 Nov 2026 10:16:25 +0000
Message-ID: <585756.rc4523637422@nixpkgs.nixlore.dev>
In-Reply-To: <585756.patch.b7c6a8030b72@nixpkgs.nixlore.dev>
References: <585756@nixpkgs.nixlore.dev> <585756.patch.b7c6a8030b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585756#discussion_r4523637422
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshift/package.nix b/pkgs/by-name/op/openshift/package.nix
> @@ -11,14 +11,14 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "openshift";
> -  version = "4.22.0-202605222050";
> +  version = "5.0.0-202610271435";
>    gitCommit = "8f1c8b5";

```suggestion
  gitCommit = "4b0a124";
```
see [4b0a124](https://github.com/openshift/oc/commit/4b0a124d300cef187037bda6f1b04caa69ab8b62)
