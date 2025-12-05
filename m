From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 9
Date: Fri, 05 Dec 2025 20:35:45 +0000
Message-ID: <467552.c3618522894@nixpkgs.nixlore.dev>
In-Reply-To: <467552@nixpkgs.nixlore.dev>
References: <467552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467552#issuecomment-3618522894
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @brianmcgillion's comment reminds me if we should revert [d2c6221](https://github.com/NixOS/nixpkgs/commit/d2c62217d3748a3ff8ac8d6c9281cb05f92ae641). Haven't tested it yet but from the posted comment, it looks like that should be a safe operation.
> > 
> > 
> > not yet, the [fix](https://nixpkgs-tracker.ocfox.me/?pr=464707) didn't reach master yet
> 
> I saw it got merged but now I see that the target branch is staging. My bad.

You could revert the workaround _on_ staging, which makes sure the reversal lands together with the proper fix
