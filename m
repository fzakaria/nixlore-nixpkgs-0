From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: migrate my 'pkgs/by-name' python packages to finalAttrs
Date: Mon, 19 Jan 2026 12:31:58 +0000
Message-ID: <481613.r3677883222@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613#pullrequestreview-3677883222
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Here is a few nits if you feel like dealing with them:
- `capital-gains-calculator`: cna use `tag` over `rev`
- `cvehound`/`fertilizer`: `python3.pkgs` -> `python3Packages`


some changelog points to `/releases` maybe consier `/release/${finalAttrs.src.tag}`?
Let me know!

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
