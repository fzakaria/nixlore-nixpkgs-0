From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: restore pure Go builds on other platforms
Date: Tue, 20 Oct 2026 19:55:27 +0000
Message-ID: <576472.c6300121215@nixpkgs.nixlore.dev>
In-Reply-To: <576472@nixpkgs.nixlore.dev>
References: <576472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576472#issuecomment-6300121215
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to keep cgo enabled on x86_64-linux and aarch64-linux to match upstream releases (and ostensibly, testing) so we don't have a repeat of #569661 and because it has some benefit in zstd speed and compression  ratio
