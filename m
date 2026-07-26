From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: 2025_09_19.623dbf6 -> 2026_07_16.090d739
Date: Sun, 26 Jul 2026 19:58:52 +0000
Message-ID: <497466.c5085150152@nixpkgs.nixlore.dev>
In-Reply-To: <497466@nixpkgs.nixlore.dev>
References: <497466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497466#issuecomment-5085150152
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally cherry-picked the latest version of this PR (`passt-2026_07_16.090d739`) and the podman tests did not hang for me (aarch64-linux and x86_64-llinux).

@vcunat, should we give this another try? We shouldn't block passt bumps indefinitely.
