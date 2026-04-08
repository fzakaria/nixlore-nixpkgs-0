From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix SIGHUP in certain flaky tests
Date: Wed, 08 Apr 2026 21:53:39 +0000
Message-ID: <495372.c4209919149@nixpkgs.nixlore.dev>
In-Reply-To: <495372@nixpkgs.nixlore.dev>
References: <495372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495372#issuecomment-4209919149
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem was introduced in coreutils 9.10, so it shouldn't be present in stable (which is on 9.8). If you are experiencing a build failure on 25.11, please file an issue. Thanks!
