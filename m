From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Thu, 05 Nov 2026 12:26:44 +0000
Message-ID: <582838.c6657955437@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6657955437
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @HeitorAugustoLN, are you interested in maintaining brave, brave-origin? 

I noticed that you agreed to be maintainer for [Helium](https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4313202433) as a committer

Brave, brave-origin doesn't build from source but uses debian pre-built binaries which is much easier to maintain than helium

Also @buckley310 already handles all version bumps, build fixes, and stable backport PRs promptly; we just need atleast one committer on meta.maintainers to review and hit merge on updates to satisfy the browser security policy.
