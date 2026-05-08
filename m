From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-nox: 5.1.4 -> 5.2.0
Date: Fri, 08 May 2026 04:05:50 +0000
Message-ID: <516315.c4403249209@nixpkgs.nixlore.dev>
In-Reply-To: <516315@nixpkgs.nixlore.dev>
References: <516315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516315#issuecomment-4403249209
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI for those who think this update broke qbittorrent: a bad lockfile can cause qbittorrent to fail to start with 5.2.0
https://github.com/qbittorrent/qBittorrent/issues/24164
