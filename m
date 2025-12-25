From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: use current coreutils env
Date: Thu, 25 Dec 2025 22:18:10 +0000
Message-ID: <474203.c3691781970@nixpkgs.nixlore.dev>
In-Reply-To: <474203@nixpkgs.nixlore.dev>
References: <474203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474203#issuecomment-3691781970
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested (on x86_64-linux) both the modified package that I noticed the issue on (uncommitted passthru.tests for gzip), and normal `less` (which worked before). Both now work.
