From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.1.0 -> 3.2.0
Date: Sun, 15 Nov 2026 20:22:23 +0000
Message-ID: <588542.c6900762238@nixpkgs.nixlore.dev>
In-Reply-To: <588542@nixpkgs.nixlore.dev>
References: <588542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588542#issuecomment-6900762238
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a flag we're using in a bunch of other derivations. And since matrix-sdk-crypto-nodejs is replaced in the postInstall anyway it seemed worth a try.

But i didn't dive deep and also didn't check what else this might influence. Next to the test not passing (though that could be unrelated) it's the reason this PR is a draft.
