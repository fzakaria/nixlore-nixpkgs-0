From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{devedition,beta}-unwrapped: 146.0b9 -> 147.0b9
Date: Sat, 10 Jan 2026 00:08:21 +0000
Message-ID: <478573.rc2677985930@nixpkgs.nixlore.dev>
In-Reply-To: <478573.patch.2eb8cbeb7841@nixpkgs.nixlore.dev>
References: <478573@nixpkgs.nixlore.dev> <478573.patch.2eb8cbeb7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478573#discussion_r2677985930
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -78,6 +78,7 @@ in
>    gtk3,
>    icu73,
>    icu77, # if you fiddle with the icu parameters, please check Thunderbird's overrides

This suggests the Thunderbird package should get an `icu78` override [here](https://github.com/NixOS/nixpkgs/blob/f799a009ed17d1e6f4089c9a00363f9379c58d29/pkgs/applications/networking/mailreaders/thunderbird/packages.nix#L81).
