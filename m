From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vors: 3.1.0 -> 5.0.0
Date: Wed, 13 Aug 2025 14:14:33 +0000
Message-ID: <433161.rc2273612699@nixpkgs.nixlore.dev>
In-Reply-To: <433161.rc2272707406@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev> <433161.rc2272707406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161#discussion_r2273612699
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
> @@ -36,21 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper

You mean so that I can use `installBin`? Did you see my comment in the other thread about that?
