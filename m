From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] linuxPackages.nvidiaPackages.legacy_*: update kernel patches
Date: Sun, 25 Oct 2026 10:01:29 +0000
Message-ID: <578687.c6396253265@nixpkgs.nixlore.dev>
In-Reply-To: <578687@nixpkgs.nixlore.dev>
References: <578687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578687#issuecomment-6396253265
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't have commit access to fix this backport, but looking at the errors there are two issues:
- Some of the patches removed in the first commit are still in use on stable, example is `kernel_6_19_patch`
- formatting is screwed up somewhere

@niklaskorz @NickCao
