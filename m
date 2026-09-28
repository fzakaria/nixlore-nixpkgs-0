From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Mon, 28 Sep 2026 22:52:38 +0000
Message-ID: <567691.c5880177345@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5880177345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so I _think_ if I replace `nodes.machine` with `containers.machine`, and then add `virtualisation.systemd-nspawn.options = [ "--bind=/dev/fuse" ];` in that attrset, it should work. I'll push and see if it works.

It's ok if it doesn't work, vm/containers are nearly drop-in replacements in the current test framework.
