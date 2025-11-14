From: "dcode" <dcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: split xdg files into their own outputs
Date: Fri, 14 Nov 2025 03:12:32 +0000
Message-ID: <461350.c3530630120@nixpkgs.nixlore.dev>
In-Reply-To: <461350@nixpkgs.nixlore.dev>
References: <461350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461350#issuecomment-3530630120
X-GitHub-Login: dcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for the distraction. After digging deeper, my issue is mostly with the way Home Manager manages the things. After forking and overriding the home-manager module for ghostty I was able to rewrite these configs without this PR patch in place.

Again, sorry for the time burden, but today I learned a lot more about how overlays and package builds and the whole system works..... versus the black magic approach I used before.
