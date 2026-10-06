From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixf,nixt,nixd: enable separateDebugInfo, specify meta.pkgConfigModules, fix LLVM discovery
Date: Tue, 06 Oct 2026 21:58:30 +0000
Message-ID: <568564.c6026212981@nixpkgs.nixlore.dev>
In-Reply-To: <568564@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564#issuecomment-6026212981
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested cross-compilation, btw.

Ah yes, I hadn't commented on it previously but I've fixed the cross-compilation point raised by @inclyc by adding the preConfigure part.
