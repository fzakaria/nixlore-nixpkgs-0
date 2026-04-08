From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 12:43:07 +0000
Message-ID: <507754.c4206303453@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4206303453
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AH good catch with the nested target/ -- I'm just so used to Rust being at the root of things.

Really helpful review, added you as a co-author on the relevant commits. Will you check the latest, to see if a rebase fixes the vulkan issues? It does seem to build in CI.

I think the Swift patch could be mainlined, they're increasingly independent from Xcode.

Will also note that somehow the generated binary on Darwin still.. does nothing -- on Linux the app actually works? The paths are not that different :( @xilec
