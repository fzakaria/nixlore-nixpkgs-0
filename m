From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: filter null values from config
Date: Wed, 29 Jul 2026 01:06:21 +0000
Message-ID: <546801.c5111544934@nixpkgs.nixlore.dev>
In-Reply-To: <546801@nixpkgs.nixlore.dev>
References: <546801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546801#issuecomment-5111544934
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have [added this PR as an input, imported the module, and set the fields I required to be `null`](https://github.com/whitestrake/nixos/commit/92bf779cb4e19fa475fcfeddfc1f456e22ea1f89), and can confirm that the resulting `resolved.conf` omits those keys and my use case is resolved. Thank you!
