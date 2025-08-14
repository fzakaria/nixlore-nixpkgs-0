From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: apply patch for CVE-2025-53859
Date: Thu, 14 Aug 2025 21:54:53 +0000
Message-ID: <433604.c3189969451@nixpkgs.nixlore.dev>
In-Reply-To: <433604@nixpkgs.nixlore.dev>
References: <433604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433604#issuecomment-3189969451
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS nginx tests for `x86_64-linux` and `aarch64-linux` are succeeding.

Currently broken tests not related to this commit:

- `nixosTests.nginx-proxyprotocol`: sniproxy fails to build
- `nixosTests.nginx-etag` on `aarch64-linux`: selenium fails to detect platform
