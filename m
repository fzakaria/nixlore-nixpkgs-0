From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sat, 13 Sep 2025 17:31:29 +0000
Message-ID: <427017.c3288665893@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3288665893
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR looks great!

This served as a good reminder for me to cherry-pick the fixes to aliases.nix I made here (missing dates + an extra "throw" in the exception string). Those would be helpful for your solution too, I think. They are in #442683 now.
