From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.332.0 -> 2.333.1
Date: Wed, 08 Apr 2026 17:27:05 +0000
Message-ID: <506237.rc3053062181@nixpkgs.nixlore.dev>
In-Reply-To: <506237.rc3052699154@nixpkgs.nixlore.dev>
References: <506237@nixpkgs.nixlore.dev> <506237.rc3052699154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506237#discussion_r3053062181
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -157,7 +157,9 @@ buildDotnetModule (finalAttrs: {
>  
>    doCheck = true;
>  
> +  # tests fail with sandboxing under darwin
>    __darwinAllowLocalNetworking = true;
> +  __noChroot = true;

Opened https://github.com/NixOS/nixpkgs/pull/508010
