From: "luringens" <luringens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Refusing to evaluate with Electron version 39.8.10 is EOL
Date: Fri, 05 Jun 2026 07:30:45 +0000
Message-ID: <528213.c4629209950@nixpkgs.nixlore.dev>
In-Reply-To: <528213@nixpkgs.nixlore.dev>
References: <528213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528213#issuecomment-4629209950
X-GitHub-Login: luringens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently logseq plugins break if you try to force the current version to run on a newer Electron. But there is a recent nightly release that support it, which this PR is working on: https://github.com/NixOS/nixpkgs/pull/516682
