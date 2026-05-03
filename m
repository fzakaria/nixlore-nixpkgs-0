From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Sun, 03 May 2026 06:39:21 +0000
Message-ID: <455432.c4365574346@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-4365574346
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's beginning to look like a chromium change is responsible for the breakage. Reverted back to 33ab1163d4cc49643926cb90090ed9fcd0e20199 and testing with that. I might have to bisect, which is going to be painful with the merge conflict.
