From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-event-stream: 0.5.7 -> 0.7.0, fixes CVE-2026-5190
Date: Thu, 16 Apr 2026 12:43:49 +0000
Message-ID: <510410.rc3093247188@nixpkgs.nixlore.dev>
In-Reply-To: <510410.rc3092956778@nixpkgs.nixlore.dev>
References: <510410@nixpkgs.nixlore.dev> <510410.rc3092956778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510410#discussion_r3093247188
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-c-event-stream/package.nix b/pkgs/by-name/aw/aws-c-event-stream/package.nix
> @@ -15,13 +15,13 @@
> [...]
>    # nixpkgs-update: no auto update
> -  version = "0.5.7";
> +  version = "0.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "awslabs";
>      repo = "aws-c-event-stream";
>      rev = "v${finalAttrs.version}";

Fixed ,thanks!
