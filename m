From: "TheJonaz" <TheJonaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moraine: init at 0.2.2
Date: Fri, 11 Sep 2026 20:33:36 +0000
Message-ID: <545756.c5640304615@nixpkgs.nixlore.dev>
In-Reply-To: <545756@nixpkgs.nixlore.dev>
References: <545756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545756#issuecomment-5640304615
X-GitHub-Login: TheJonaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another gentle bump — still sitting on `9.needs: reviewer`, and nothing has changed on my side since the last one: checks are green, it adds one new package under `pkgs/by-name` plus a maintainer-list entry, rebuilds a single package on Linux and nothing on Darwin.

One note in case it helps a reviewer decide: this PR packages 0.2.2, while upstream is now at 0.3.1. I've deliberately left the version alone so the diff under review stays stable — happy to bump it here instead if you'd rather land it current.
