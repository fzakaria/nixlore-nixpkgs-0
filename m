From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Wed, 02 Sep 2026 18:51:14 +0000
Message-ID: <555141.rc3917546272@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3897307065@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3897307065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3917546272
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
> @@ -0,0 +1,400 @@
> [...]
> +    oneOf
> +    path
> +    str
> +    submodule
> +    ;
> +in
> +{
> +  options.services.opengist = {

Also https://github.com/NixOS/nixpkgs/blob/a338deb8a1d11ead60c3d20b03f466b745514c38/nixos/modules/system/service/README.md

I didn't realise docs for this were this scattered.
