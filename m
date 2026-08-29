From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 17:27:19 +0000
Message-ID: <547702.rc3887209521@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.c20fc0738681@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.c20fc0738681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887209521
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Unified command-line binary for streaming to AirPlay 1 (RAOP) and AirPlay 2 devices";
> +    homepage = "https://github.com/music-assistant/airplay-cli";
> +    license =
> +      with lib.licenses;
> +      AND [
> +        gpl2Plus
> +        asl20
> +      ];

Are you sure about the license?

Quote from https://github.com/music-assistant/airplay-cli/tree/v0.5.3#license:

> This project as a whole — and the released binaries — are distributed under the GNU General Public License, version 3 ([LICENSE](https://github.com/music-assistant/airplay-cli/blob/v0.5.3/LICENSE)).

```suggestion
    license = lib.licenses.gpl3Only;
```
