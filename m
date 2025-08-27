From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-adobe-{100dpi,75dpi,utopia-{100dpi,75dpi,type1}}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Wed, 27 Aug 2025 21:57:10 +0000
Message-ID: <437110.rc2305377834@nixpkgs.nixlore.dev>
In-Reply-To: <437110.rc2304523792@nixpkgs.nixlore.dev>
References: <437110@nixpkgs.nixlore.dev> <437110.rc2304523792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437110#discussion_r2305377834
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -64,6 +64,11 @@ lib.mapAttrs mkLicense (
>        free = false;
>      };
>  
> +    adobeUtopia = {
> +      fullName = "Adobe Utopia Font License";
> +      spdxId = "Adobe-Utopia";
> +    };

I mean SPDX accepts it, so they have evaluated it to to comply with their inclusion principles, which means:
> The license substantially complies with one of the following open source definitions (even if not submitted for approval or these organization have not considered the license):
> - [Open Source Definition (OSD)](https://opensource.org/osd) from the Open Source Initiative (OSI)
> - [Free Software Definition](https://www.gnu.org/philosophy/free-sw.en.html) from the Free Software Foundation (FSF)
> - [Open Source Hardware Definition](https://www.oshwa.org/definition/) from the Open Source Hardware Association (OSHWA)
> - [Open Definition](http://opendefinition.org/od/2.1/en/) from the Open Knowledge Foundation
> - [Free Cultural Works definition](https://freedomdefined.org/Definition) from Freedom Defined.org

the argument could be
> Permission to [..] provided [...] that the following trademark symbol and attribution appear in all unmodified copies of the software

implies that modified copies are allowed, since this clause would be useless otherwise

since i am not a lawyer i would just trust spdx on the freeness of the license
