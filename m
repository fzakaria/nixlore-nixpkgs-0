From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Thu, 02 Apr 2026 19:59:25 +0000
Message-ID: <505505.c4180169246@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4180169246
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn @shokerplz I see. I think the version bumping #506103 can happen first, and then I will redo this PR. At very least, I can avoid awkward wording such as "soon-outdated".

@MiniHarinn I can make suggestions, but I would need some help. What I need help most is to map those all-capital environment variable names into good Nix-style configuration names.

By the way, I must say I am very impressed by the Nix packaging. It internalizes lots of configuration constraints that I did not expect a package would do. The "mistakes" I tried to correct in this PR are mostly due to ambiguous wording in documentation (and I have fixed it). Thank you for your wonderful work.
