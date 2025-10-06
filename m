From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Mon, 06 Oct 2025 20:03:31 +0000
Message-ID: <447147.c3373793735@nixpkgs.nixlore.dev>
In-Reply-To: <447147@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#issuecomment-3373793735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be split in two commits.

- librespot-ma: init at $version
- music-assistant: use librespot-ma as spotify provider
  - this one should include the patch
