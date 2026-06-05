From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: make mpv dependency optional
Date: Fri, 05 Jun 2026 12:20:43 +0000
Message-ID: <525593.r4436178717@nixpkgs.nixlore.dev>
In-Reply-To: <525593@nixpkgs.nixlore.dev>
References: <525593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525593#pullrequestreview-4436178717
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm looking at the documentation, the jukebox cannot be disabled at buildtime, but can be at runtime. In that case I think your original suggestion is fine - since it's an opt-in change, it's fair to assume that users who disable it will have their instance configured appropriately. Sorry for the confusion.

Reviewed-by: autrimpo <autrimpo@users.noreply.github.com>
