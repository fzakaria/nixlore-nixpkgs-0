From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Tue, 16 Jun 2026 07:47:52 +0000
Message-ID: <531744.c4716172525@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4716172525
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bit unexpected since with the changes now Darwin is resolved, but aarch64-linux isn’t. However pkgCross to aarch64 worked locally—& stopped showing that std being missing on cross compilation.

Cross compilation is very different from native compilation. You can use nixpkgs-review-gha to build your package on other architectures natively
