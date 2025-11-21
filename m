From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: Exception: Failed to compile BPF module <text>
Date: Fri, 21 Nov 2025 13:23:00 +0000
Message-ID: <463712.c3563017360@nixpkgs.nixlore.dev>
In-Reply-To: <463712@nixpkgs.nixlore.dev>
References: <463712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463712#issuecomment-3563017360
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay actually it's fixed in 0.35.0 which has already been merged in unstable, let's just backport it to 25.05 -- https://github.com/NixOS/nixpkgs/pull/463745

(I'm not sure we want to support running unstable kernel with stable bcc, but it shouldn't hurt the other way around either from what I can see)
