From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 13:45:34 +0000
Message-ID: <599980.c7588046014@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7588046014
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I needed to reach for #533343 with `etc.overlay.enable` to handle the etc side of things.
> 
> And just to clarify, I do have this working locally. I'm not just guessing at what needs to be done. Though I know my setup isn't exactly in a default state. So if this change isn't worth it on its own, I'd understand.

I disagree tremendously. `nixpkgs` is a huge repository and we can't change paths in one PR. Switching to a type-safe language like Rust for our safety checks is a good idea.
