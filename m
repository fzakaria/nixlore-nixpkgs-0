From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amaranth: relax pyvcd dep
Date: Sat, 24 Oct 2026 17:12:22 +0000
Message-ID: <577811.r5639098990@nixpkgs.nixlore.dev>
In-Reply-To: <577811@nixpkgs.nixlore.dev>
References: <577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577811#pullrequestreview-5639098990
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amaranth and glasgow lgtm

I'm unable to judge the cynthion gateware builder patch, but my intuition tells me that a python bump should not induce a timing violation. That should be attributed to a nextpnr or platform database update
