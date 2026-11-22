From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Sun, 22 Nov 2026 21:30:27 +0000
Message-ID: <565558.r6014626571@nixpkgs.nixlore.dev>
In-Reply-To: <565558@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#pullrequestreview-6014626571
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot, this is highly appreciated.

I'm going to merge now, having this in-tree is IMHO quite valuable already.

That being said, I do wonder what keeps us from putting this into the actual pkgs.glibc[1], at least for the native builds. We should be cautious with this and provide an easy knob to switch it off, but 12min is OK I'd say for being able to make sure our glibc is actually sound. Wdyt @joaosreis ?

[1] only the final one, I wouldn't want to run the test-suite for each step in the bootstrap chain

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
