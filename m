From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 22:51:58 +0000
Message-ID: <446307.c4130341838@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130341838
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding a previous comment, I don't see (maybe I'm missing something ?) any use in using DynamicUser while providing a user at the same time, but it adds complexity, so as far as my understanding goes, I'm in support of just letting it go.

We could also go the other way around: Removing the user and keeping `DynamicUser` instead. But one of the main reasons why I started to use `DynamicUser=true` is due to this RFC: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
