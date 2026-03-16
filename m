From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 15:59:24 +0000
Message-ID: <492341.rc2941340725@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856557746@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856557746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2941340725
X-GitHub-Login: emilylange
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

Not happy that we have to guess what upstream is doing with those binaries. I suppose this is a risk you have to take.

I can offer you to keep an eye on the diffs when bumping `music-assistant` and ping you as maintainer of this if I spot changes to those binaries.
