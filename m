From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lidarr: 2.13.3.4711 -> 2.14.5.4836
Date: Sun, 12 Oct 2025 12:39:49 +0000
Message-ID: <451297.rc2423873597@nixpkgs.nixlore.dev>
In-Reply-To: <451297.patch.c36e4f49f722@nixpkgs.nixlore.dev>
References: <451297@nixpkgs.nixlore.dev> <451297.patch.c36e4f49f722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451297#discussion_r2423873597
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix

```suggestion
    maintainers = with lib.maintainers; [ ramonacat ];
```
Since you care about this package, do you have interest in becoming a maintainer? If you are listed as maintainer it is easier to keep the package up-to-date with updateScript and the bot PRs.

Just make sure to add your name to the [maintainers list](https://github.com/NixOS/nixpkgs/tree/master/maintainers) in a second commit, then add a 3rd commit (using my suggestion above) named:
`lidarr: add maintainer ramonacat`
