From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sun, 05 Apr 2026 07:41:28 +0000
Message-ID: <506089.c4188472342@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4188472342
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this go against Discord's TOS?

> if so, should this be in the official NixOS packages?

By this logic that would mean we would have to drop Vencord and Equicord and all other 3rd party Discord clients, as Discord doesn't allow any 3rd party clients or modifications

Practically nobody has ever been banned for using 3rd party clients or modifications (when used in "good faith"), Discord seemingly only cares that you don't hammer their API (which obv none of these stuff do)

EDIT: I re-read it again and as well I saw your edit, seems like we misunderstood each other, to clarify it's disabled by default ofc, and I said in PR itself, it's enabled implicitly by using 3rd party modification like Vencord or Equicord as you're knowingly breaking ToS anyways
