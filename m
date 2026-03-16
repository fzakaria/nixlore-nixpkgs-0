From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 16:04:39 +0000
Message-ID: <492341.rc2941374636@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.7abc4361f831@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.7abc4361f831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2941374636
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pname = "libraop";
> +  version = "0-unstable-2026-02-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "music-assistant";
> +    repo = "libraop";
> +    # we try to closely match the commit used in the last music-assistant release from
> +    # https://github.com/music-assistant/server/tree/dev/music_assistant/providers/airplay/bin

Same as `cliairplay`:

```suggestion
    # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
```
