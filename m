From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: add prebuilt binary for darwin
Date: Sun, 19 Oct 2025 22:40:26 +0000
Message-ID: <451263.c3420018640@nixpkgs.nixlore.dev>
In-Reply-To: <451263@nixpkgs.nixlore.dev>
References: <451263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451263#issuecomment-3420018640
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `clash-verge-rev` is built from source on Linux, it is best to call the pre-built binary package `clash-verge-rev-bin` as in one of your previous PRs; contrary to what https://github.com/NixOS/nixpkgs/pull/443129#issuecomment-3296435310 said, the naming is not uncommon at all in Nixpkgs (as there are `electron-bin`, `firefox-bin`, `julia-bin`, etc).
