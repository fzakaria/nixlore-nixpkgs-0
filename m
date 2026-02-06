From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Fri, 06 Feb 2026 21:00:29 +0000
Message-ID: <476301.rc2775999077@nixpkgs.nixlore.dev>
In-Reply-To: <476301.rc2775757660@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.rc2775757660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2775999077
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh

Yeah, it's not the best message.  Something like "include /lib/ when searching for DLLs" maybe?

It does create links next to the DLLs though, so it is changing where the links go, in a way.
