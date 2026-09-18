From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrpack-install: fix build on darwin, modernize
Date: Fri, 18 Sep 2026 14:05:14 +0000
Message-ID: <563889.rc4047435990@nixpkgs.nixlore.dev>
In-Reply-To: <563889.rc4043141787@nixpkgs.nixlore.dev>
References: <563889@nixpkgs.nixlore.dev> <563889.rc4043141787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563889#discussion_r4047435990
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
> @@ -27,7 +24,7 @@ buildGoModule {
>    ldflags = [
>      "-s"
>      "-w"

Done, thank you!
