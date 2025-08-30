From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sat, 30 Aug 2025 08:38:55 +0000
Message-ID: <437972.rc2311861254@nixpkgs.nixlore.dev>
In-Reply-To: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2311861254
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix b/lib/tests/modules/declare-submoduleWith-onlydefinesconfig.nix
> @@ -0,0 +1,20 @@
> +{ lib, ... }:
> +let
> +  sub = {
> +    options.config = lib.mkOption {

Please dont create options named config.
This gets confusing because there is config.config now. Which of those are you trying to set in the testcase? Or is that the intention?
