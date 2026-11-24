From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: load a potential system wide git config file
Date: Tue, 24 Nov 2026 12:18:32 +0000
Message-ID: <579716.c7131256358@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716#issuecomment-7131256358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this a breaking change? It just fixes that we break expected features from git by setting `credential.helper = osxkeychain`. This already works like this on Linux and is the expected way according to the documentation, so this is a bug fix in my eyes.

> there is upstream kernel threads between git and apple devs that I think should be included with the change in the commit message or comments so that this context is available to maintinaers in the future

What discussion are you talking about? I wrote this on my own trying to fix my configuration on nix-darwin.
