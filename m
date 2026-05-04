From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman 6.0: BoltDB removal and SQLite migration plan
Date: Mon, 04 May 2026 21:24:26 +0000
Message-ID: <489717.c4374591558@nixpkgs.nixlore.dev>
In-Reply-To: <489717@nixpkgs.nixlore.dev>
References: <489717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489717#issuecomment-4374591558
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable has Podman 5.8.2 right now. I am running a bit older commit, with 5.8.1, and was able to migrate my home-assistant container without any issues by stopping it and running `podman system migrate --migrate-db`.

I am guessing, this is a 26.11 problem though.
