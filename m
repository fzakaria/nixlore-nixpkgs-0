From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.98.5 -> 1.98.8
Date: Fri, 24 Jul 2026 02:48:08 +0000
Message-ID: <537129.c5065652721@nixpkgs.nixlore.dev>
In-Reply-To: <537129@nixpkgs.nixlore.dev>
References: <537129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537129#issuecomment-5065652721
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heysupratim
> I can see from your commit that it requires an update of a SHA value. Where do you typically get that from?

[Here's the relevant section](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-updating-source-hashes) of the Nixpkgs documentation. You can read example 306 on that page to help understand it. Essentially you set the hash to an empty string, try to build the derivation and then when you get an error message, copy the expected hash from the error.

Let me know if you need any more help :)
