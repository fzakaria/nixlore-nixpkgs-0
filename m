From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gamemode: programs.gamemode.enable = true doesn't build
Date: Fri, 30 Jan 2026 20:57:47 +0000
Message-ID: <483652.c3825698930@nixpkgs.nixlore.dev>
In-Reply-To: <483652@nixpkgs.nixlore.dev>
References: <483652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483652#issuecomment-3825698930
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How strange. Gamemode seems to compile on 25.11, and the `mpfr` library that is mentioned having a file being too short in the logs hasn't been modified since before that release. [This Unix Stack Exchange answer](https://unix.stackexchange.com/a/727342) remarks that they encountered an error like this when doing some Nix work, and had accidentally `sed`'d some binary files. Have you tried manually purging that copy of `mpfr-4.2.2` from your store and get Nix to re-download it?
