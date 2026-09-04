From: "bradfitz" <bradfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.0 -> 1.27.1
Date: Fri, 04 Sep 2026 02:21:00 +0000
Message-ID: <559618.c5534754865@nixpkgs.nixlore.dev>
In-Reply-To: <559618@nixpkgs.nixlore.dev>
References: <559618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559618#issuecomment-5534754865
X-GitHub-Login: bradfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spot checking, so far it looks like all those failures are pre-existing, but it's wandb-core that uses go 1.27 and changing go 1.27 made that whole python world rebuild? But scikit-learn has been broken on Hydra for a few days now?

I can keep looking to figure out if Go 1.27.1 somehow caused anything, but Go is super serious about not regressing things even in minor releases, and even more so in patch releases, so I'd be surprised.
