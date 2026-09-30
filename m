From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition: 156.0b4 -> 158.0b1
Date: Wed, 30 Sep 2026 03:58:23 +0000
Message-ID: <568484.rc4140667864@nixpkgs.nixlore.dev>
In-Reply-To: <568484.patch.af339e3335a2@nixpkgs.nixlore.dev>
References: <568484@nixpkgs.nixlore.dev> <568484.patch.af339e3335a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568484#discussion_r4140667864
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
> @@ -10,12 +10,12 @@
> [...]
> -  version = "156.0b4";
> +  version = "158.0b1";
>    applicationName = "Firefox Developer Edition";
>    branding = "browser/branding/aurora";
>    src = fetchurl {
>      url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
> -    sha512 = "5ebdcd33004516625f90f1862b66198e80b906074371cfa2be22e44666fecbe5f93301290427f2860b45a94918d645ae0a26eed32c78b46136c745b1dcf89a1b";
> +    sha512 = "B4Dj9Y2N0/UYY6pbOr/+1ZqFrWk/mhXlneDXy5Jvaa7vo11ovdz+uI0UgojnrFzwPds7M7JU2w54HK0HY0ysFg==";

<s>This doesn't appear to be a SHA512 anymore.</s> Er, I guess this is the base-32 representation? It's not what the update script generates, that's for sure.

Appreciate the help, but I already have an update of this package queued on my build machine; it'll be released when the build succeeds.
