From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: add xz input for liblzma
Date: Sat, 23 Aug 2025 12:24:23 +0000
Message-ID: <436143.c3216845360@nixpkgs.nixlore.dev>
In-Reply-To: <436143@nixpkgs.nixlore.dev>
References: <436143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436143#issuecomment-3216845360
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely caused by libtiff no longer propagates xz (added the context to commit message when squash merging).

- #292568

I've verified that this PR `nix log .#gimp3 | grep found | grep NO` is identical to last success hydra build.
