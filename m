From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 12 Dec 2025 07:23:12 +0000
Message-ID: <467970.c3645246658@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#issuecomment-3645246658
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and added some enhancements like set euo -pipefail

These should be in a separate commit instead of mixed in the history. This could be the source of why the forge & Git can’t cleanly follow the renames/moves since too many things are happening. I believe a separate commit for moves not only makes this easier to review, but also review any of these “enhancements” on their own.
