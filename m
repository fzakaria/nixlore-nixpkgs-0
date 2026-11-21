From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: fix build on MinGW
Date: Sat, 21 Nov 2026 06:59:57 +0000
Message-ID: <591142.c7058965418@nixpkgs.nixlore.dev>
In-Reply-To: <591142@nixpkgs.nixlore.dev>
References: <591142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591142#issuecomment-7058965418
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not be mixing mingw and visual studio like that. What is the failure without the build inputs change?

Just seems like updating the sdk fixes the issue. Huh
I was getting: https://termbin.com/o5djq
