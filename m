From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Mon, 30 Nov 2026 18:46:59 +0000
Message-ID: <595419.c7288355887@nixpkgs.nixlore.dev>
In-Reply-To: <595419@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#issuecomment-7288355887
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, but you shouldn't require the server in order to run the client

I agree, but a separate output gives you that.

I would add the separate output to `copyparty` for `u2c`, and then if you want you can define a top-level `u2c` attribute pointing at `copyparty.u2c` in `all-packages.nix`.
