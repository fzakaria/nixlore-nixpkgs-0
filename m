From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 15:01:18 +0000
Message-ID: <492341.rc2940944465@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2940944465
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "cliairplay";
> +  version = "0-unstable-2025-12-30";
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "cliairplay";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin

Linking to the `stable` branch would be slightly more accurate than `dev`:

```suggestion
    # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
```
