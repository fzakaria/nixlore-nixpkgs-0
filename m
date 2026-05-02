From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: build with CGO_ENABLED=0 to match upstream
Date: Sat, 02 May 2026 05:02:26 +0000
Message-ID: <515746.c4363004405@nixpkgs.nixlore.dev>
In-Reply-To: <515746@nixpkgs.nixlore.dev>
References: <515746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515746#issuecomment-4363004405
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we backport this to the release branch?
I would think so, but it does potentially change behavior.

IMHO as a flux maintainer, this is a bugfix, but it's been built with implicit defaulted platform options for a long time.
