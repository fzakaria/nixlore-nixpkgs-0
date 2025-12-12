From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 12 Dec 2025 15:13:14 +0000
Message-ID: <452275.c3646936558@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3646936558
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still have to look in detail at that PR but what you are suggesting here is to import and use the packages set with the grammars provided by that PR overriding *all* the versions with the one declared by helix upstream, right? Not manually overriding only the ones which give problems with helix?

In this case I like the approach, I may mark this PR as a draft and rebase it onto that one while I attempt it. Hoping that it will be merged soon :crossed_fingers:
