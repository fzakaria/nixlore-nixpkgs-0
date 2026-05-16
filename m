From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 16 May 2026 09:55:06 +0000
Message-ID: <512256.c4466517888@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#issuecomment-4466517888
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll need to have a look if the test can be dropped. I would prefer to keep the tests if possible. Only can be dropped if the case is no longer needed. Is that the case here?

I don't really see the case myself tbh. It's testing to make sure the error message matches... the error message, but like, why?
Feels like it's just double-code to me, but I didn't write the test so it might be ensuring smtn, like that it actually errors or smtn idk.
The problem is since we've introduced a substitution introduced [here](https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3146172541), I can't just do the same and copy paste it over.
I am inexperienced with testing, so I don't even know if substitution in tests is possible. If they are and someone can clue me in on some docs or smtn I will just do that instead, but if it isn't possible then we either have to drop our string substitution in the error, or drop the test.
