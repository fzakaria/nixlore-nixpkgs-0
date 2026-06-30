From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:38:28 +0000
Message-ID: <537167.r4603931368@nixpkgs.nixlore.dev>
In-Reply-To: <537167@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#pullrequestreview-4603931368
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Considering how much headaches this is giving me I think we need some tests for `make_tmpdir` function. Ensure that it cover all cases.
