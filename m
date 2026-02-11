From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Wed, 11 Feb 2026 07:19:05 +0000
Message-ID: <482166.c3882769353@nixpkgs.nixlore.dev>
In-Reply-To: <482166@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#issuecomment-3882769353
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done quite a bit of thinking with this. I am going to need to seperate the node and server into its own packages. This whole thing has become a much larger process, and I may have to split this PR into multiple PRs, one for the packages and the scope, and another for the module and its documentation

I already have made progress towards splitting it, but im yet to commit. I feel as though splitting it into two sub packages within a scope is much better for being determinate, and more modular, as right now you can't have one without the other
