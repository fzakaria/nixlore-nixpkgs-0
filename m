From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: patch in absolute path to `which`
Date: Sun, 29 Mar 2026 19:59:35 +0000
Message-ID: <504728.c4150979608@nixpkgs.nixlore.dev>
In-Reply-To: <504728@nixpkgs.nixlore.dev>
References: <504728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504728#issuecomment-4150979608
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This involved running scripts from 4ti2 during the buildPhase, where which is not in PATH.

Wait, wouldn't adding `which` to `nativeBuildInputs` suffice for this purpose?
