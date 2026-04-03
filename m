From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Fri, 03 Apr 2026 23:36:15 +0000
Message-ID: <506422.c4185619491@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4185619491
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, there's [precedent](https://github.com/NixOS/nixpkgs/pull/475552) for backporting JetBrains releases and it seems to be the Right Thing™️ to do.

It seems the update script got stuck with an infinite timeout while updating the plugins. I'll try to fix that and update the PR. But so far I'm not convinced that the PR should not exist or that it is not worth completing and merging.
