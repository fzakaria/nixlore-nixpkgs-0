From: "d2weber" <d2weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltatouch: 1.14.3 -> 2.22.0
Date: Wed, 05 Nov 2025 14:08:44 +0000
Message-ID: <457975.r3421413345@nixpkgs.nixlore.dev>
In-Reply-To: <457975@nixpkgs.nixlore.dev>
References: <457975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457975#pullrequestreview-3421413345
X-GitHub-Login: d2weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this feedback helps getting the package to work. To test it, I had to use nixGL but this is probably expected for a x11 app with nix.

I noticed, that the version of libdeltachat is more recent than the one of deltatouch. This can lead to incompatibility problems but I'm not sure how to fix that.
