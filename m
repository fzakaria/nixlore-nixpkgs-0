From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprviz: init at 0.6.1
Date: Sat, 13 Sep 2025 09:48:15 +0000
Message-ID: <442448.r3220123096@nixpkgs.nixlore.dev>
In-Reply-To: <442448@nixpkgs.nixlore.dev>
References: <442448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442448#pullrequestreview-3220123096
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oi there and welcome to Nixpkgs. Here's a couple code notes.

Some general suggestions:
- (re)read the contributing docs on title conventions, both commit and PR must adhere to them. make your init commit match your PR title (which is correct-ish btw)
- and make `HyprViz` in the title lowercase, cuz that's the attrpath of the package (`pkgs.hyprviz`, not `pkgs.HyprViz`)
