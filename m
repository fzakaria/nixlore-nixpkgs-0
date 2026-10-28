From: "nguyenphivn" <nguyenphivn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-ngosen: init at 1.6.4
Date: Wed, 28 Oct 2026 13:02:43 +0000
Message-ID: <575620.c6469680955@nixpkgs.nixlore.dev>
In-Reply-To: <575620@nixpkgs.nixlore.dev>
References: <575620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575620#issuecomment-6469680955
X-GitHub-Login: nguyenphivn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.6.4 (released 2026-10-28) and dropped the `NGOSEN_RUST_CORE` flag, which 1.6
removed along with the old Go core. Build and its 59 tests pass on x86_64-linux.

Drafted with Claude Code, reviewed by me.
