From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] podman: 5.8.2 -> 5.8.4
Date: Fri, 03 Jul 2026 22:48:53 +0000
Message-ID: <536367.c4879715928@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367#issuecomment-4879715928
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to remove one of the commits, since I believe the one that limits the platform to linux can't actually be backported, and needs to be fixed in master too. (Or do what I did and cherry pick the fix too.)
