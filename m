From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: crashes when attempting to start screenshare
Date: Thu, 31 Jul 2025 17:45:06 +0000
Message-ID: <429341.c3140841993@nixpkgs.nixlore.dev>
In-Reply-To: <429341@nixpkgs.nixlore.dev>
References: <429341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429341#issuecomment-3140841993
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robertodr wrote:
> This is the most recent commit for which screensharing works `c74638883aabd10cdd020ca8dad0435aaf967a8f` It's version 6.5.3.2773, but it's the next commit that seems to be breaking things for me.

@philiptaron wrote:
> [c746388](https://github.com/NixOS/nixpkgs/commit/c74638883aabd10cdd020ca8dad0435aaf967a8f) works, but [1b1cb04](https://github.com/NixOS/nixpkgs/commit/1b1cb045a4e2f5f830488b5119707a83a2aa328b) fails?! Or [4d3f28a](https://github.com/NixOS/nixpkgs/commit/4d3f28abcefa9b09a4694d9d61f9c9ab5d7da822)?

I suspect, the "next" commit is the next one in stable branch, that would be https://github.com/NixOS/nixpkgs/commit/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47 .  Anyways, I prepared a pull request to revert the part of that commit that touches QT environment: https://github.com/NixOS/nixpkgs/pull/429903
