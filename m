From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic, supersonic-wayland: 0.21.1 -> 0.22.0
Date: Thu, 30 Jul 2026 04:12:03 +0000
Message-ID: <547129.c5126340927@nixpkgs.nixlore.dev>
In-Reply-To: <547129@nixpkgs.nixlore.dev>
References: <547129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547129#issuecomment-5126340927
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You beat me to it. I had a merged x11+wayland derivation ready, but I hit the same vendor issue. I didn't know about `proxyVendor` - see https://github.com/NixOS/nixpkgs/pull/547295, I've added you as co-author.

That's if we want to merge them, otherwise this is fine to keep the two separate binaries.
