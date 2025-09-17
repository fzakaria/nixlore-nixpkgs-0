From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 17 Sep 2025 15:04:24 +0000
Message-ID: <435964.rc2355847680@nixpkgs.nixlore.dev>
In-Reply-To: <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355847680
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix

> I also wanted to ask if emacs-overlay already has a fix in place to migrate away from fetchFromSavannah

Already? No. Probably it is doable but it may suffer from the same bug as #436534.

We need to justify the extra work.  In other words, what is the benefit of removing `fetchFromSavannah` over only using `fetchFromSavannah` when necessary?
