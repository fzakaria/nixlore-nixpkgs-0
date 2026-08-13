From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 15:53:20 +0000
Message-ID: <551948.rc3776901894@nixpkgs.nixlore.dev>
In-Reply-To: <551948.rc3772504803@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev> <551948.rc3772504803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#discussion_r3776901894
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix

> Then just disable checks for aarch64 if that is flaky as well.

It failed once on `x86_64-linux` locally, so I’d be remiss to just disable them outright. We would have to disable them in all platforms then, and I have the feeling that that would be worse. At least like that we get feedback that upstream can hopefully turn into work to fix the test.

What do you think?
