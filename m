From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: migrate my 'pkgs/by-name' python packages to finalAttrs
Date: Mon, 19 Jan 2026 13:44:18 +0000
Message-ID: <481613.c3768411968@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613#issuecomment-3768411968
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `capital-gains-calculator`: cna use `tag` over `rev`

I disagree with the use of `tag` in `meta`, as it is too easily broken (can't find the issue to link to unfortunately). I've only reluctantly used `rev` here (IIRC because a reviewer really wanted it).

> some changelog points to `/releases` maybe consier `/release/${finalAttrs.src.tag}`? Let me know!

As I said, I am of the opinion that `changelog` should not really use `src` if it can avoid it, I usually link to the release page instead.
