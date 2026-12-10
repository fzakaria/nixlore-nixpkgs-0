From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: 26.13.0 -> 26.22.0
Date: Thu, 10 Dec 2026 03:49:54 +0000
Message-ID: <599879.c7574339702@nixpkgs.nixlore.dev>
In-Reply-To: <599879@nixpkgs.nixlore.dev>
References: <599879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599879#issuecomment-7574339702
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210034954.BTOdNH4dqazUXKRwFGvzGg4DoUupZCJTEJ3J_ZbOKmY@z>

Oh it's as simple as `version="$(curl -s https://broth.itch.zone/itch-setup/linux-amd64/LATEST)"` for `itch-setup`.

Documentation: https://github.com/itchio/itch-setup#broth

Can see where it gets complicated with all the other sources involved. Think it's still doable though.
