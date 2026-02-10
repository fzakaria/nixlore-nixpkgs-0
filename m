From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] postgresql: minor version updates
Date: Tue, 10 Feb 2026 11:09:57 +0000
Message-ID: <489036.c3876949082@nixpkgs.nixlore.dev>
In-Reply-To: <489036@nixpkgs.nixlore.dev>
References: <489036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489036#issuecomment-3876949082
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR to master had 999 rebuilds, thus did not cause a CI failure for rebuilds. The backport now has a few more (1038), but I still don't want to delay these CVEs for weeks. Thus merging despite the CI failure.
