From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 21:49:36 +0000
Message-ID: <508474.rc3068642330@nixpkgs.nixlore.dev>
In-Reply-To: <508474.rc3068208125@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev> <508474.rc3068208125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#discussion_r3068642330
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix b/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix
> @@ -1,37 +1,12 @@
> [...]
>    passthru = super.passthru or { } // {
> -    # Returns the raw source from apple-oss-distributions repo.
> -    # This is mostly useful for copying private headers needed to build other source releases.
> -    #
> -    # Note: The source releases are mostly not used to build the SDK. Unless they can be used to build binaries,
> -    # they’re not used.
>      sourceRelease =
>        name:

I hadn’t planned on removing it, but we could. Is one release before removal a long enough of a deprecation cycle?
