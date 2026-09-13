From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.8.8 -> 6.1.4
Date: Sun, 13 Sep 2026 20:55:52 +0000
Message-ID: <562693.c5656077177@nixpkgs.nixlore.dev>
In-Reply-To: <562693@nixpkgs.nixlore.dev>
References: <562693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562693#issuecomment-5656077177
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone working on this update yet? Looks massive: packages and modules need adjusting, plus breaking changes from dropping iptables, slirp4netns, CNI, cgroups v1, and BoltDB.

Also surprised to see the Podman team is only two people for such a core package.
