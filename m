From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jiter: use the upstream Cargo.lock
Date: Sun, 06 Dec 2026 02:58:15 +0000
Message-ID: <598169.c7450339556@nixpkgs.nixlore.dev>
In-Reply-To: <598169@nixpkgs.nixlore.dev>
References: <598169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598169#issuecomment-7450339556
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Put each package in its own PR.

I have both `bbox` and `rure` in the same PR (https://github.com/NixOS/nixpkgs/pull/598173) -- I can split it up further but both of those derivations are leaf packages that can be merged into master (unlike jiter which needs to target staging).

> Identify why each of these packages had a vendored `Cargo.lock`.  Use `git blame` to find the original PR where the file was vendored; there should be an explanation there.

jiter 0.5.0 was added in 615a21118a403c20f65e902cdebcb14040db9c63; jiter 0.5.0 doesn't include a Cargo.lock file

> If you are using a LLM to make the changes, you need to label the changes appropriately.

Updated
