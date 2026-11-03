From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 20:54:05 +0000
Message-ID: <582714.c6615181343@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#issuecomment-6615181343
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I checked all the in-tree consumers of `sane-backends`, and none of them look like third party backends (that aren't already handled).
