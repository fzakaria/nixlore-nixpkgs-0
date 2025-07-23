From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules: Fetch systems over HTTPS
Date: Wed, 23 Jul 2025 17:13:40 +0000
Message-ID: <427484.c3109468095@nixpkgs.nixlore.dev>
In-Reply-To: <427484@nixpkgs.nixlore.dev>
References: <427484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427484#issuecomment-3109468095
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to switch to https. 

But, if we do it now, there'll be a large merge conflict with staging (after a recent mass bump). What do you think about waiting for that to reach master first? Or about retargeting to staging?

See: 
- https://github.com/NixOS/nixpkgs/pull/424897
- https://nixpk.gs/pr-tracker.html?pr=424897
