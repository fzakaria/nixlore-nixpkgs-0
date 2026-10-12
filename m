From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 20:48:07 +0000
Message-ID: <512785.r5495800282@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#pullrequestreview-5495800282
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit concerned about the usefulness of this test. 🙈

Having a test is great. But it isn't wired to a package. So the only place it's realistically executed will be hydra.

The best chance i would see for such a test failure on hydra being noticed and looked into is during the Zero Hydra Failures campaign.
But for that to happen it would have to degrade again in the first place (hopefully not all that realistic) and then for it to actually matter it would require that nobody ran into it on unstable and fixed it.

And that all seems rather unrealistic to me and probably not like a reason to regularly spin up a VM for over and over again.

Maybe i am missing something and this isn't a hard no from my side, but i do hope it's understandable from where i'm coming and why i'm raising this point.
