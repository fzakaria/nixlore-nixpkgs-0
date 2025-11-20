From: "Algunenano" <Algunenano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix darwin builds
Date: Thu, 20 Nov 2025 19:06:57 +0000
Message-ID: <463043.c3559615955@nixpkgs.nixlore.dev>
In-Reply-To: <463043@nixpkgs.nixlore.dev>
References: <463043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463043#issuecomment-3559615955
X-GitHub-Login: Algunenano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS the patch for `HAVE_STRCHRNUL` is no longer required so it's simpler to just remove complexity and leave the OSX  build the same as for Linux. I'll create a PR with the removal and backport it to 25.11 so the patch can be removed
