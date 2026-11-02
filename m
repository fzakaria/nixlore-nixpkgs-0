From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: use node 24
Date: Mon, 02 Nov 2026 11:19:17 +0000
Message-ID: <582165.c6575829721@nixpkgs.nixlore.dev>
In-Reply-To: <582165@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165#issuecomment-6575829721
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This second commit fixes something that was already broken with the Zotero 10.0.6 package. It did not build in sandboxed darwin builds because it was trying to invoke the sandbox-blocked /usr/bin/codesign. I changed it to use `darwin.sigtool`.
