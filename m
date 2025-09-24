From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs-lib/pythonVars: add support for imports and lib.mkRaw
Date: Wed, 24 Sep 2025 20:15:43 +0000
Message-ID: <444053.rc2376959130@nixpkgs.nixlore.dev>
In-Reply-To: <444053.rc2376939347@nixpkgs.nixlore.dev>
References: <444053@nixpkgs.nixlore.dev> <444053.rc2376939347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444053#discussion_r2376959130
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1002,16 +1010,43 @@ optionalAttrs allowAliases aliases
>                  python3
>                  black

No, the realisation of this drv is the python file that can be used by other derivations with extra packages as build inputs. This only specifies what's needed to generate that python file, not to actually eval or run it.
