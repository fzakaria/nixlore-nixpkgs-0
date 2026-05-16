From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Sat, 16 May 2026 10:02:12 +0000
Message-ID: <519749.c4466530829@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4466530829
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Considering this is a security fix, I'd simply disable tests on Darwin and proceed to merge this.

(`__darwinAllowLocalNetworking = true` would probably fix the issue based on my experience, but I don't think debugging the test failure on Darwin brings a lot of value.)
