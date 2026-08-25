From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.238 -> 2.1.245
Date: Tue, 25 Aug 2026 07:43:01 +0000
Message-ID: <556326.c5407132653@nixpkgs.nixlore.dev>
In-Reply-To: <556326@nixpkgs.nixlore.dev>
References: <556326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556326#issuecomment-5407132653
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks! According to the [release notes](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md), a new zst distribution has been added with this release which we could adopt.

> Improved native install and auto-update download size: the binary is now zstd-compressed (about 75 MB instead of 340 MB on Linux x64)

Here's my migration PR to get an idea of the required changes: https://github.com/mirkolenz/infra/commit/4b95147d84483aea420c49441edd018c6d5bca00
