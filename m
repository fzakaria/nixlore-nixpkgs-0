From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Mon, 10 Nov 2025 18:49:08 +0000
Message-ID: <458569.c3513399175@nixpkgs.nixlore.dev>
In-Reply-To: <458569@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#issuecomment-3513399175
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest release v1.1.46. The version mismatch issue persists (binary still reports 0.1.0), but I've opened https://github.com/gpu-mode/popcorn-cli/issues/25 to track it upstream.

Changes made based on review feedback:
- Refactored to use `finalAttrs` pattern
- Changed `rev` to `tag` parameter
- Added upstream issue link to comment
- Updated to latest version (1.1.46)
