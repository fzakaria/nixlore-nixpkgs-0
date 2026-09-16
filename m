From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 01:58:35 +0000
Message-ID: <553446.c5690872496@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5690872496
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get more specific, what I'm seeing is that user@0.service is not getting started, but user-runtime-dir@0.service is. I believe this is also only happening now that startSession is true, as it doesn't seem to happen on a machine that is running nixos-unstable which doesn't have this change yet.
