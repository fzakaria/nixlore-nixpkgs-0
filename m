From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Thu, 16 Jul 2026 10:02:12 +0000
Message-ID: <540555.rc3594456851@nixpkgs.nixlore.dev>
In-Reply-To: <540555.rc3576953649@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev> <540555.rc3576953649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#discussion_r3594456851
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -382,6 +382,12 @@ lib.mapAttrs mkLicense (
>        free = false;
>      };
>  
> +    cc-by-nc-30-igo = {
> +      spdxId = "CC-BY-NC-3.0 IGO";

Got this merged into spdx a few hours ago https://github.com/spdx/license-list-XML/pull/3031 spdxId is now [`CC-BY-NC-3.0-IGO`](https://spdx.github.io/license-list-data/CC-BY-NC-3.0-IGO.html)
