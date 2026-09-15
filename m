From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_25,buildGo125Module: drop
Date: Tue, 15 Sep 2026 03:36:37 +0000
Message-ID: <563177.c5674350107@nixpkgs.nixlore.dev>
In-Reply-To: <563177@nixpkgs.nixlore.dev>
References: <563177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563177#issuecomment-5674350107
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we add something release notes too? not sure what the norms are/have historically been done

it doesn't look like release notes have been made in the past. and generally speaking, folks don't usually write release notes where you can get an even more targeted eval error/warning that says the same thing exactly where it happens. ime, release notes tend to be reserved for the things which you *can't* automatically notify users of in that way, and it's helpful to avoid ballooning their volume since they're a lot to wade through as it is. that is to say, i think the aliases are enough and match what's been done historically.
