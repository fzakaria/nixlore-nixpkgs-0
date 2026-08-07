From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ord: 0.27.1 -> 0.29.0
Date: Fri, 07 Aug 2026 14:44:22 +0000
Message-ID: <550185.c5218482102@nixpkgs.nixlore.dev>
In-Reply-To: <550185@nixpkgs.nixlore.dev>
References: <550185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550185#issuecomment-5218482102
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure comes from unable to bind local network.

https://github.com/ordinals/ord/blob/0.29.0/crates/mockcore/src/lib.rs#L134-L137

darwin failure needs to add `__darwinAllowLocalNetworking = true;` but I think it is not required if it builds when sandboxing is relaxed.
