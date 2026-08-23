From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix interpreter paths in contrib scripts
Date: Sun, 23 Aug 2026 00:14:31 +0000
Message-ID: <553198.c5383317534@nixpkgs.nixlore.dev>
In-Reply-To: <553198@nixpkgs.nixlore.dev>
References: <553198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553198#issuecomment-5383317534
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, finally managed to build it proper - by disabling rust - that shrinks the build size just to manageable.
Was now actually able to run fixed `git-jump` - works like a charm now.
