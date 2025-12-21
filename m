From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 15:55:52 +0000
Message-ID: <470774.c3678939469@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3678939469
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we are currently absuing `fetchurl`s `urls` mechanism to "select" a mirror from a list of candidates for the maven packages...

The "mirror" resolution might be broken currently, and should be fixed by https://github.com/NixOS/nixpkgs/pull/471851. Could you try testing against that?
