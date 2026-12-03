From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Thu, 03 Dec 2026 15:09:06 +0000
Message-ID: <589177.c7382649734@nixpkgs.nixlore.dev>
In-Reply-To: <589177@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#issuecomment-7382649734
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's some context missing here. How is this package supposed to be used? It seems to create a stack of `.jar` files, but they're not actually used for anything.

I think the context is now clear. RPGFramework is a dependency of CommLink6 and, since RPGFramework packaged through this pr, CommLink6 can also be packaged from source and this time it won't add the updater. It will only add CommLink6 as a usable character generator. As you can see in the [source](https://bitbucket.org/rpgframework-cloud/shadowrun-6/), there are a lot of other consumers of [RPGFramework](https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/). Currently, mostly because I like Shadowrun 6 character generation, only one consumer, CommLink6, is needed for this PR. ;D
