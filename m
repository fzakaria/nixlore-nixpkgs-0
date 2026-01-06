From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kine: 0.14.5 -> 0.14.9
Date: Tue, 06 Jan 2026 16:54:07 +0000
Message-ID: <477478.c3715480315@nixpkgs.nixlore.dev>
In-Reply-To: <477478@nixpkgs.nixlore.dev>
References: <477478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477478#issuecomment-3715480315
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the darwin build failure expected? If so, you should consider setting `meta.platforms = lib.platforms.linux` or adding darwin to [`meta.badPlatforms`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-badPlatforms) (as appropriate). If the failure is not expected, do you plan to fix it before merging?
