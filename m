From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 14:38:35 +0000
Message-ID: <431322.c3160457124@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3160457124
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but like 837 files in nixpkgs depend on libx11 which is probably more than 800 packages
so checking each of them if they use x11-xcb.pc or just x11.pc is kind of a lot

edit: it is even more
