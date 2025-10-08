From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: fix cmake4 compatibility
Date: Wed, 08 Oct 2025 09:12:17 +0000
Message-ID: <449828.c3380581702@nixpkgs.nixlore.dev>
In-Reply-To: <449828@nixpkgs.nixlore.dev>
References: <449828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449828#issuecomment-3380581702
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, it looks like a fix is already available upstream: [Molcas/OpenMolcas@2e3e53d](https://github.com/Molcas/OpenMolcas/commit/2e3e53d343bf877ed8749b6ccf70de2505685cc8). Can you fetch parts of this commit instead of vendoring?

The upstream fix you cite only applies to the top-level CMake file. The patch applied here fixes the subpackages, that are configured independently.  Our "vendored" patch is needed either way.
