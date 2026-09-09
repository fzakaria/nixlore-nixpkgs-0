From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BuildKit Git URL subdir component can cause access to restricted files
Date: Wed, 09 Sep 2026 00:23:35 +0000
Message-ID: <504454.c5593829426@nixpkgs.nixlore.dev>
In-Reply-To: <504454@nixpkgs.nixlore.dev>
References: <504454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504454#issuecomment-5593829426
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `buildkit` 0.28.1 and the latest bumps are to 0.32.2 by 5fc8baf23e61 on master and 0.30.0 by 00829e67f7a8 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
