From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix minimal build
Date: Thu, 30 Jul 2026 14:39:42 +0000
Message-ID: <547200.c5132244480@nixpkgs.nixlore.dev>
In-Reply-To: <547200@nixpkgs.nixlore.dev>
References: <547200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547200#issuecomment-5132244480
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely this should at most be a checkInput?  But I also fear that if I accept this change without a fix being sent upstream to QEMU, our "minimal" QEMU will forever be stuck with this non-minimal dependency.
