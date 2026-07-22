From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Wed, 22 Jul 2026 23:58:05 +0000
Message-ID: <536032.c5052835431@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-5052835431
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests still seem to be flaky outside of x86_64-linux, so I inevitably decided to disable tests for all platforms except static x86_64-linux.
