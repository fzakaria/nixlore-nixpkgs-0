From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: 1.21.10r2535 -> 26.2r2622
Date: Wed, 26 Aug 2026 12:40:58 +0000
Message-ID: <552455.c5425436452@nixpkgs.nixlore.dev>
In-Reply-To: <552455@nixpkgs.nixlore.dev>
References: <552455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552455#issuecomment-5425436452
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0hax I've updated it to 2622 and I've got the new append args method as well, since the hold add args didn't allow for JVM arg passthru.

Anyone else please lmk if there is anything else to maintain here.

It should be pretty easy to make an autoupdate script for this. The endpoints are just exposed with the full dir structure so it's pretty easy to find what the latest version is.

If anyone wants to do that, that would be great so Ryan can just do it for us instead. I'm pretty busy with some other things, but it would be fun to work on together if anyone else wants to do it with me.
