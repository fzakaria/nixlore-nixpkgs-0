From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 27 Feb 2026 15:29:56 +0000
Message-ID: <492341.rc2864896761@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856570996@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856570996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2864896761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "libraop";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin
> +    rev = "f49284282ea4ea740d07fabc230b4182f8c69a74";
> +    fetchSubmodules = true;

🤔 that might make the build easier as we can just hardcode one static or maybe even shared object for all platforms. I can try it for the libs that already exist but I think a big part of them are just tiny libraries no one else is using 😅
