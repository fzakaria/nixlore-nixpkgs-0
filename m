From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scrutiny*: 0.8.1 -> 1.9.1; change upstream; add new ZFS collector
Date: Tue, 20 Jan 2026 00:54:04 +0000
Message-ID: <481809.c3770580465@nixpkgs.nixlore.dev>
In-Reply-To: <481809@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809#issuecomment-3770580465
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I've left all three of these packages marked as Linux-only, though upstream claims that they should work on Darwin as well. Scrutiny and the metrics collector built fine for me on aarch64-darwin, though the ZFS collector would need to not have ZFS added to its path since nixpkgs ZFS doesn't build on Darwin.
