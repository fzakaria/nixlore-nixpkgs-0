From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {sigrok-cli, libsigrok, pulseview, libsigrok-sipeed}: bump version, init libsigrok fork
Date: Sat, 24 Jan 2026 14:22:48 +0000
Message-ID: <483165.c3794741033@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165#issuecomment-3794741033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be achieved by `final: prev: { libsigrok = final.libsigrok-sipeed; }` downstream. Patching would be better, but I'm not really comfortable declaring that this big code addition is fine to ship to users necessarily.
