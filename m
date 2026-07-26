From: "scheemik" <scheemik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.98.5 -> 1.98.8
Date: Sun, 26 Jul 2026 13:28:49 +0000
Message-ID: <537129.c5083675785@nixpkgs.nixlore.dev>
In-Reply-To: <537129@nixpkgs.nixlore.dev>
References: <537129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537129#issuecomment-5083675785
X-GitHub-Login: scheemik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Was the `tailscale-1.98.8` branch supposed to be backported to the `nixos-26.05` branch? I see that Tailscale v1.98.8 is available in the `unstable` channel, but the most recent version available in `nixos-26.05` is v1.98.5. 

I took a look at how to [manually backport changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests) to see if I could write a PR for this, but it went a bit over my head.

Edit: I see this is now a moot point as [Commit 5f9ab4d](https://github.com/NixOS/nixpkgs/commit/5f9ab4dd736783c5d05ecd39ba9829b6c4792f76) backported Tailscale v1.98.9 to the 26.05 branch.
