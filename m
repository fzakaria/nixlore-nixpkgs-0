From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: Pin cadical version to 2.1.3 to fix bv_decide
Date: Wed, 29 Apr 2026 09:46:09 +0000
Message-ID: <514456.c4342554068@nixpkgs.nixlore.dev>
In-Reply-To: <514456@nixpkgs.nixlore.dev>
References: <514456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514456#issuecomment-4342554068
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you should put the pinned cadical, or its version, inside the attribute set so that it can be overridden by downstream code.  But maybe you had good reasons not to do so?  I am not the most knowledgeable person about nixpkgs.

Also, I was a bit surprised that this works without changing any hash for `cadical`, but by looking at its definition I saw that the `cadical` package already provides the `2.1.3` hash, and selects it automatically when the version is set to `2.1.3`, so that's good.
