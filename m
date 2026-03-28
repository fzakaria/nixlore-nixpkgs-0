From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: build with -fzero-init-padding-bits=unions
Date: Sat, 28 Mar 2026 14:29:26 +0000
Message-ID: <504318.c4148171993@nixpkgs.nixlore.dev>
In-Reply-To: <504318@nixpkgs.nixlore.dev>
References: <504318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504318#issuecomment-4148171993
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang actually recently made the opposite behaviour change, so it zeroes the full unions by default now.  It has no flag to control this that I could find.
