From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: set default package version to 1.8
Date: Thu, 29 Jan 2026 11:10:57 +0000
Message-ID: <476894.rc2741124442@nixpkgs.nixlore.dev>
In-Reply-To: <476894.rc2682833241@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev> <476894.rc2682833241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894#discussion_r2741124442
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -865,7 +865,9 @@ in
>      services.kanidm.package =
>        let
>          pkg =
> -          if lib.versionAtLeast config.system.stateVersion "24.11" then
> +          if lib.versionAtLeast config.system.stateVersion "26.05" then

Is there a proper EOL policy for kanidm? Because If there is we should be aim to follow the EOL policy as much as possible.
