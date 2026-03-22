From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ardour: add aarch64-darwin support
Date: Sun, 22 Mar 2026 14:26:56 +0000
Message-ID: <502132.c4106346944@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132#issuecomment-4106346944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, Ardour has a huge number of implicit dependencies and outdated libraries with fixed versions, so a patch is needed to reproduce them while fixing the broken build scripts on arm64. The official repository has been left neglected despite the build scripts absolutely not working even with clean dependency resolution, and there seems to be no intention to respond to pull requests, so we need to apply the patch ourselves.
