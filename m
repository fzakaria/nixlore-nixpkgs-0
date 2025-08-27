From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: fix build with rustc 1.89
Date: Wed, 27 Aug 2025 04:51:53 +0000
Message-ID: <437213.r3158251550@nixpkgs.nixlore.dev>
In-Reply-To: <437213@nixpkgs.nixlore.dev>
References: <437213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437213#pullrequestreview-3158251550
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! This is fixed upstream by [migrating from xbuf.rs to Vec](https://github.com/tectonic-typesetting/tectonic/commit/d6a402d870c1720fb63300a24b20309ba500789d), namely the whole module is removed, so we have no choice but to vendor a patch.

**Update:** [builds fine](https://github.com/bryango/nix-build-action/actions/runs/17258387527/job/48974558575) & tested compilation of a nontrivial TeX document on aarch64-darwin.

Reviewed-by: bryango <bryango@users.noreply.github.com>
