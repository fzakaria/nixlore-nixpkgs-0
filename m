From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Wed, 19 Nov 2025 05:06:22 +0000
Message-ID: <462094.c3550823234@nixpkgs.nixlore.dev>
In-Reply-To: <462094@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#issuecomment-3550823234
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llvm patch is included with 21.1.6 so if we bump to it before this PR, we can avoid the backport.
