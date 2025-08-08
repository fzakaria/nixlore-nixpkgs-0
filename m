From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: 2.3.1 -> 2.3.2
Date: Fri, 08 Aug 2025 21:20:30 +0000
Message-ID: <431937.rc2264007231@nixpkgs.nixlore.dev>
In-Reply-To: <431937.rc2263056973@nixpkgs.nixlore.dev>
References: <431937@nixpkgs.nixlore.dev> <431937.rc2263056973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431937#discussion_r2264007231
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -33,7 +33,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

Alright, I think you are referring to the fact that `-s` implies `-w` since <https://tip.golang.org/doc/go1.22#linker>.

Still odd to include that in your `openbao` version bump, as this change is not related to that `openbao` version bump specifically, but whatever.
