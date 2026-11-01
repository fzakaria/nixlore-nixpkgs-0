From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Sun, 01 Nov 2026 17:21:13 +0000
Message-ID: <565775.c6561293814@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6561293814
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is 100% going to conflict with the changes to openjdk/generic.nix in #580394, so please don't merge this into master as is. you can either rebase onto staging-next and merge into staging-next before that lands, or wait until that lands (in a few more days) and rebase and merge to master.
