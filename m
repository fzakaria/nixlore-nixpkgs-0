From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: 1.0.0-beta -> 1.0.0
Date: Fri, 27 Nov 2026 14:27:03 +0000
Message-ID: <593866.r6089616149@nixpkgs.nixlore.dev>
In-Reply-To: <593866@nixpkgs.nixlore.dev>
References: <593866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593866#pullrequestreview-6089616149
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* there is a lot of Windows logic here, how to i test it?
* generation and installation of manuals and completions seems to be independent of `installManPages` and `installShellCompletions`, is this intended?
* You use `stdenv.buildPlatform.canExecute stdenv.hostPlatform` despite having a cross build workaround
