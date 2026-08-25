From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 154.0 -> 154.0.1
Date: Tue, 25 Aug 2026 13:32:53 +0000
Message-ID: <556376.rc3853492289@nixpkgs.nixlore.dev>
In-Reply-To: <556376.patch.f31b8a2e047e@nixpkgs.nixlore.dev>
References: <556376@nixpkgs.nixlore.dev> <556376.patch.f31b8a2e047e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556376#discussion_r3853492289
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
> @@ -1,1859 +1,1859 @@
>  {
> -  version = "154.0";
> +  version = "154.0.1";
>    sources = [
>      {
> -      url = "https://archive.mozilla.org/pub/firefox/releases/154.0/linux-x86_64/ach/firefox-154.0.tar.xz";
> +      url = "https://archive.mozilla.org/pub/firefox/releases/154.0.1/linux-x86_64/ach/firefox-154.0.1.tar.xz";

Maybe more suitable for a follow-up PR: using `version` in these URLs would shorten the diff. Also, would it make sense to include the `version` from `pkgs/applications/networking/browsers/firefox/packages/firefox.nix`, so that the variable isn't duplicated?
