From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Sun, 16 Aug 2026 21:18:49 +0000
Message-ID: <538271.c5309722756@nixpkgs.nixlore.dev>
In-Reply-To: <538271@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271#issuecomment-5309722756
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory the amount of tests probably is lower on 26.05 (like when I opened it) but shrug, it can go to staging-nixos on both.

Hexa (amongst others) converted a bunch more in the past weeks, so that's not a surprise (and also the reason this should go to staging-nixos; if `simple-nspawn` would've been the only one you'd still get the label, but then I would've made an exception here).
