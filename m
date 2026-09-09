From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NanoMQ has Heap Buffer Overflow in URI Parameter Parsing
Date: Wed, 09 Sep 2026 00:30:40 +0000
Message-ID: <512405.c5593894814@nixpkgs.nixlore.dev>
In-Reply-To: <512405@nixpkgs.nixlore.dev>
References: <512405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512405#issuecomment-5593894814
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `nanomq` 0.24.11, which is in both master (bd34c3ee3d69) and release-26.05 (bd34c3ee3d69) and the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
