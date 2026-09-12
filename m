From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steelix: build grammars from source
Date: Sat, 12 Sep 2026 23:39:32 +0000
Message-ID: <540253.rc3998011604@nixpkgs.nixlore.dev>
In-Reply-To: <540253.rc3997458608@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev> <540253.rc3997458608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253#discussion_r3998011604
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix

According to the [packaging guide](https://docs.helix-editor.com/master/building-from-source.html#configuring-helixs-runtime-files), we should use the grammar from the source repo, not whatever version is in the system.
