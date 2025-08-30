From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sat, 30 Aug 2025 08:43:10 +0000
Message-ID: <437972.rc2311862931@nixpkgs.nixlore.dev>
In-Reply-To: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2311862931
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix b/lib/tests/modules/define-submoduleWith-onlydefinesconfig.nix
> @@ -0,0 +1,7 @@
> +{
> +  submodule =
> +    { foo, bar, ... }:

Can i still use 'config' and 'lib' here?
