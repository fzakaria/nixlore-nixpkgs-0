From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Mon, 18 May 2026 15:20:23 +0000
Message-ID: <520174.rc3260036893@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3259974988@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3259974988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3260036893
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix

We can't - CI gives an error if `lib/` imports anything in `pkgs/`.
