From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Sat, 18 Oct 2025 14:59:14 +0000
Message-ID: <452990.c3418533247@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3418533247
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thank you for the detailed review! I've addressed all your feedback:

**Changes made:**
- Removed extra whitespace in conkeyscan/package.nix  
- Used full commit hash (f6cf61cc42fcc07930a06891b6c4a2653bfbf47f)  
- Added comment linking to upstream PR (CompassSecurity/conkeyscan#3)
- Split into two separate commits:
  1. `conkeyscan: replace random-user-agent with fake-useragent` (de4de85)
  2. `python3Packages.random-user-agent: remove` (2329cce)
- Fixed alias message (removed "python3Packages." prefix)

The conkeyscan changes now precede the random-user-agent removal as requested.

@fabaff confirmed this approach is correct—random-user-agent was only added for conkeyscan originally.

Ready for re-review!
