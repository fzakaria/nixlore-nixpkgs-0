From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 11:39:07 +0000
Message-ID: <581031.c6576199134@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6576199134
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamppborah Agree with recutita, I'd keep `zigDeps`. Maybe add a comment above it saying sandboxed Darwin needs `--option sandbox false` for this one, so the `CertificateBundleLoadFailure` doesn't confuse anyone.
