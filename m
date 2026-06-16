From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir/erlang: deprecated top-level attributes
Date: Tue, 16 Jun 2026 15:19:19 +0000
Message-ID: <531974.rc3421940306@nixpkgs.nixlore.dev>
In-Reply-To: <531974.rc3416156963@nixpkgs.nixlore.dev>
References: <531974@nixpkgs.nixlore.dev> <531974.rc3416156963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531974#discussion_r3421940306
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -708,15 +712,19 @@ mapAliases {
>    epick = throw "'epick' has been removed as it has been unmaintained upstream since November 2022"; # Added 2026-02-07
>    eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
>    eriscmd = throw "'eriscmd' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
> +  erlang = warnAlias "'erlang' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.erlang' instead." beamPackages.erlang; # added 2026-06-15

That's not really the pattern here in aliases. I've provided one indicator, which should be sufficient.
