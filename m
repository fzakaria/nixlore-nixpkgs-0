From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{devedition,beta}-unwrapped: 146.0b9 -> 147.0b9
Date: Sat, 10 Jan 2026 00:28:30 +0000
Message-ID: <478573.rc2678006836@nixpkgs.nixlore.dev>
In-Reply-To: <478573.rc2677985930@nixpkgs.nixlore.dev>
References: <478573@nixpkgs.nixlore.dev> <478573.rc2677985930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478573#discussion_r2678006836
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -78,6 +78,7 @@ in
>    gtk3,
>    icu73,
>    icu77, # if you fiddle with the icu parameters, please check Thunderbird's overrides

Yep, looks like that needs one. Add it.
