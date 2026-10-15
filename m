From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Thu, 15 Oct 2026 00:08:47 +0000
Message-ID: <570621.c6181279692@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#issuecomment-6181279692
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be aware that if you're comparing something like cpuTime for that number, it's non-deterministic.

Still looks good to me, though.
