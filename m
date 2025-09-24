From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Wed, 24 Sep 2025 00:40:25 +0000
Message-ID: <428636.c3326018862@nixpkgs.nixlore.dev>
In-Reply-To: <428636@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#issuecomment-3326018862
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's get clarification around the failing Linux checks (hash mismatch) before moving forward with this.

Good catch, I always miss the "neutral" checks. Weird that Darwin and Linux have different hashes. I rebuilt on Linux and added the hash, I tried the Linux hash on Darwin, but it does not like it, it seems genuinely different
