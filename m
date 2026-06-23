From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: strip debug info from the kernel modules at install
Date: Tue, 23 Jun 2026 20:23:48 +0000
Message-ID: <534025.r4556836413@nixpkgs.nixlore.dev>
In-Reply-To: <534025@nixpkgs.nixlore.dev>
References: <534025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534025#pullrequestreview-4556836413
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Had to check if there was something like `separateDebugInfo` for kernel modules, but that doesn't appear to be the case.

So this change is probably the correct approach.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
