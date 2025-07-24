From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tup: fuse readirplus patch
Date: Thu, 24 Jul 2025 17:07:48 +0000
Message-ID: <427602.c3114220055@nixpkgs.nixlore.dev>
In-Reply-To: <427602@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602#issuecomment-3114220055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tup is currently broken for Linux and it is probably currently broken for Darwin. The bug cannot be trigged in the Nix sandbox because it use FUSE and I don't have a way to test on Darwin. From my perspective I have to assume that Darwin is broken in either case.
