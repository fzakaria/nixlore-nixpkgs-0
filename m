From: "anna-oake" <anna-oake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: do not update child packages
Date: Mon, 09 Mar 2026 11:13:57 +0000
Message-ID: <495822.c4023003047@nixpkgs.nixlore.dev>
In-Reply-To: <495822@nixpkgs.nixlore.dev>
References: <495822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495822#issuecomment-4023003047
X-GitHub-Login: anna-oake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it failed...
#497743 #497741 #497740 #497739 #497738

Any idea why? Maybe because nixpkgs-update only checks the core derivation (where src is) for the skip comment? I was worried it would. 

What's left to try:
- Teach nixpkgs-update to look for the skip comment in derivations like these
- Add these packages to the hardcoded skiplist in nixpkgs-update
- Any other way to suppress these updates I'm unaware of? I'm new here, sorry.
