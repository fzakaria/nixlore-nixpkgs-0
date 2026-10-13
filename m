From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update license metadata section with modern practices
Date: Tue, 13 Oct 2026 12:27:30 +0000
Message-ID: <573331.rc4258598843@nixpkgs.nixlore.dev>
In-Reply-To: <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
References: <573331@nixpkgs.nixlore.dev> <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573331#discussion_r4258598843
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -220,7 +223,7 @@ If this list is not empty, the package is marked as "insecure", meaning that it
>  
>  ## Licenses {#sec-meta-license}
>  
> -The `meta.license` attribute should preferably contain a value from `lib.licenses` defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix), or in-place license description of the same format if the license is unlikely to be useful in another expression.
> +The `meta.license` attribute should preferably contain a value from `lib.licenses` defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix).

No vagueness please.  Cut:
'should preferably' 

Just say directly, what to do.

Like: 

Use the license from lib. 
If none is available see how to specify a custom license.


But I'm not a license guy. Just noticed that the language doesn't make a clear statement which is required by the styleguide.
