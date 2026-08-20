From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add snapshot before activation option
Date: Thu, 20 Aug 2026 17:10:29 +0000
Message-ID: <535406.c5359220631@nixpkgs.nixlore.dev>
In-Reply-To: <535406@nixpkgs.nixlore.dev>
References: <535406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535406#issuecomment-5359220631
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably not add this option to nixpkgs, since it seems pretty user specific, but if it's popular enough it won't hurt.

If we do want to include this option though, I'd prefer it to be `boot.zfs.datasets.<name>.snapshotBeforeActivation`. This structure will let us add more dataset level settings rather than continue to assemble lists of strings at the `boot.zfs` toplevel.
