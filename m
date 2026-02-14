From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix tests on sandboxed Darwin with recent Nix/Lix
Date: Sat, 14 Feb 2026 13:41:50 +0000
Message-ID: <429415.rc2807503953@nixpkgs.nixlore.dev>
In-Reply-To: <429415.patch.d06c035d0051@nixpkgs.nixlore.dev>
References: <429415@nixpkgs.nixlore.dev> <429415.patch.d06c035d0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429415#discussion_r2807503953
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch b/pkgs/by-name/li/libuv/fix-tests-in-darwin-sandbox.patch
> @@ -0,0 +1,65 @@
> [...]
> +-#define TEST_POLL_FIFO_PATH "/tmp/uv-test-poll-fifo"
> ++#define TEST_POLL_FIFO_PATH "uv-test-poll-fifo"
> + #endif
> + TEST_IMPL(poll_bad_fdtype) {
> + #if !defined(__sun) && \
> +--
> +2.50.1
> +

As far as I can tell the whole file is unused now? Am I missing something?
