From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: use structuredAttrs instead of passAsFile
Date: Thu, 10 Sep 2026 10:07:46 +0000
Message-ID: <561690.rc3977934799@nixpkgs.nixlore.dev>
In-Reply-To: <561690.patch.2f644d9055c3@nixpkgs.nixlore.dev>
References: <561690@nixpkgs.nixlore.dev> <561690.patch.2f644d9055c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561690#discussion_r3977934799
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -49,10 +49,12 @@ let
>        {
>          inherit (poolOpts) phpPackage phpOptions;

Do we even need to inherit phpPackage here - it's referenced directly below?
