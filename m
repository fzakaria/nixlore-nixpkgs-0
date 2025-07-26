From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: macvendor.db is missing due to a typo.
Date: Sat, 26 Jul 2025 20:28:27 +0000
Message-ID: <428282.c3123346975@nixpkgs.nixlore.dev>
In-Reply-To: <428282@nixpkgs.nixlore.dev>
References: <428282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428282#issuecomment-3123346975
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for raising this, sorry for the copypasta
Raised https://github.com/NixOS/nixpkgs/pull/428690 to fix this.
I also added a bit in the setup script to download the vendor file, since I noticed this wasn't present on my test system after the fix. Turns out this is explicitly downloaded by upstream's installation script rather than by the daemon itself.
