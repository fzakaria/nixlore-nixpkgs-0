From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 12 Dec 2025 08:32:47 +0000
Message-ID: <467970.c3645477728@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#issuecomment-3645477728
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong(ish)—Git doesn’t track moves in the way I thought, however Git can track renames/moves thru a heuristics _if_ the files are identical, which is why move (or migrate) operations should be in separate commits. Adding extra stuff not only makes it harder to review & but makes it more difficult for the Git engine to follow the history which is why it appears gone.
