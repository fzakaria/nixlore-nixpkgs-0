From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansiterminal: fix licenses
Date: Thu, 08 Jan 2026 09:06:34 +0000
Message-ID: <478001.rc2671519590@nixpkgs.nixlore.dev>
In-Reply-To: <478001.rc2671500540@nixpkgs.nixlore.dev>
References: <478001@nixpkgs.nixlore.dev> <478001.rc2671500540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478001#discussion_r2671519590
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansiterminal/default.nix b/pkgs/development/ocaml-modules/ansiterminal/default.nix
> @@ -3,7 +3,6 @@
>    buildDunePackage,
>    fetchurl,
>  }:
> -

Thank you for pointing that out. It seems that another formatter removed this empty line, so I've fixed it.
