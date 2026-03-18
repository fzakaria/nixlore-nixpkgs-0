From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Wed, 18 Mar 2026 22:13:06 +0000
Message-ID: <492341.rc2956523614@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856557746@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856557746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2956523614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "0.0.0-unstable-2025-12-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "cliairplay";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin
> +    rev = "4660d886585d6bf8f32e889feec2a0e8975c51dc";

I mean, if we have a better idea how to check that and fail properly if things are out of date I would take it, but so far I only had bad ideas like trying to parse the git log 😅 

Yeah, would be cool to get a ping when I definitely need to update. Not sure how much of an issue this will be in the long run, I guess we must find out?
