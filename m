From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krew: fix version display
Date: Wed, 18 Mar 2026 03:00:08 +0000
Message-ID: <500022.c4079294625@nixpkgs.nixlore.dev>
In-Reply-To: <500022@nixpkgs.nixlore.dev>
References: <500022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500022#issuecomment-4079294625
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `src.tag` or `nix(pkgs)` could work.
However, I feel we could also keep `leaveDotGit` since it is still widely used. I would like to defer to the package maintainer's or committer's preferences for this.
If you think I should add any more changes to this PR, please let me know.

Search results as of 2026-03-18:

* 33: ["Commit=" buildGoModule leaveDotGit](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22Commit%3D%22+buildGoModule+leaveDotGit&type=code)
* 18: ["Commit=v${finalAttrs.version}" buildGoModule](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22Commit%3Dv%24%7BfinalAttrs.version%7D%22&type=code)
* 5: ["Commit=nix" buildGoModule](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22Commit%3Dnix%22+buildGoModule&type=code)
