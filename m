From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Fix rebuild when `compressStep = false`
Date: Mon, 25 May 2026 13:00:49 +0000
Message-ID: <523928.c4534460816@nixpkgs.nixlore.dev>
In-Reply-To: <523928@nixpkgs.nixlore.dev>
References: <523928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523928#issuecomment-4534460816
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@korken89 Nope, doesn't work. Tried opening KiCad with this patch applied, going into `Preferences > Manage Symbol/Footprint Libraries...` and clicking "Reset Libraries" to simulate a clean install -- this left me with no global libraries. The KiCad process does have the variable `NIX_KICAD10_STOCK_DATA_PATH` in its environment, though.
