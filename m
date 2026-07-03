From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Fri, 03 Jul 2026 16:53:54 +0000
Message-ID: <516530.c4878156495@nixpkgs.nixlore.dev>
In-Reply-To: <516530@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#issuecomment-4878156495
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see, got it.

I wonder if it makes sense to only escape dollar-signs inside a string? Sorry if I'm rehashing something that was talked about before, but I don't think it's too unlikely somebody relies on the dollar sign for vars anywhere, no?

Anyways, your plan sounds good. Would be appreciated if you could port the test-changes as well though.
