From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: modernize
Date: Thu, 20 Aug 2026 17:26:16 +0000
Message-ID: <554720.rc3823838543@nixpkgs.nixlore.dev>
In-Reply-To: <554720.rc3823500157@nixpkgs.nixlore.dev>
References: <554720@nixpkgs.nixlore.dev> <554720.rc3823500157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554720#discussion_r3823838543
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
> @@ -22,7 +25,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

You are right, proof https://pkg.go.dev/cmd/link@go1.26.0
