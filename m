From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing panel icons
Date: Fri, 19 Dec 2025 13:03:59 +0000
Message-ID: <470057.c3675005498@nixpkgs.nixlore.dev>
In-Reply-To: <470057@nixpkgs.nixlore.dev>
References: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057#issuecomment-3675005498
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Findings so far: 
- Yes, the issue is reproducible with the snippet you gave.
- I downgraded `cosmic-panel` to `beta.8` and yet this isn't resolved. It seems to me that this is influenced by change in another core COSMIC package.
