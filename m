From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Fri, 25 Sep 2026 11:22:49 +0000
Message-ID: <565702.c5831565043@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#issuecomment-5831565043
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance for 6.4.0 with android/musl/wasm sdk's?

I have 6.4.0 almost done. I did them separately. The 6.3.3 update will be the one to add bootstrapping and the update script while 6.4.0 will be the mundane update that just bumps versions and updates patches (as a test/demo that Swift updates are easier now). I expect the next staging cycle to have 6.4.0 not 6.3.3.

I would like SDKs to take advantage of the Android, Musl, and WASI infrastructure in Nixpkgs. Those will come with cross-compilation (after 6.4.0 lands but hopefully for 26.11).
