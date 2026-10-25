From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix system libs
Date: Sun, 25 Oct 2026 02:48:41 +0000
Message-ID: <578522.c6392630996@nixpkgs.nixlore.dev>
In-Reply-To: <578522@nixpkgs.nixlore.dev>
References: <578522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578522#issuecomment-6392630996
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fix for staging. The failure I encountered was wasmtime 48.0.6 on staging, where cargo setup hook now forces system libraries (commit 44cddf92c432). So when we set ZSTD_SYS_USE_PKG_CONFIG=1 we get the missing pkg-config failure on master as well.

I've amended the PR text and title to make this clear
