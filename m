From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Mon, 29 Jun 2026 15:10:32 +0000
Message-ID: <535845.c4834064651@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4834064651
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to this pr avoiding needless I/O, which could improve build times (though I'm unsure how substantial this is), I will be reopening this for now even though #536292 feels like a more "standard" fix.

Once the the treewide fixes land in unstable, local perf won't be as big of a concern, however I do still believe a separate pr should be opened to address this. a8540a6fda7de3b87b38b20e57cf6dae8352bc72 has fixed the build issues
