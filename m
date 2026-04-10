From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Fri, 10 Apr 2026 18:40:31 +0000
Message-ID: <487177.c4225948087@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-4225948087
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the current state, no, it uses a pre-built binary but it is verified as part of the node-modules FOD. I am currently wondering if we can use the pre-built binary (as part of the node-modules FOD) without building any of it in Nix, because the node-modules FOD is checked by its hash anyway. What do you think?



> From the current state, no, it uses a pre-built binary but it is verified as part of the node-modules FOD. I am currently wondering if we can use the pre-built binary (as part of the node-modules FOD) without building any of it in Nix, because the node-modules FOD is checked by its hash anyway. What do you think?

I prefer building it via Nix since it's Rust it shouldn't be too complex. :3

But if it is too much of a burden a pre-built module is fine imo.
