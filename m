From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pynitrokey
Date: Thu, 11 Sep 2025 23:10:44 +0000
Message-ID: <438287.c3282921143@nixpkgs.nixlore.dev>
In-Reply-To: <438287@nixpkgs.nixlore.dev>
References: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287#issuecomment-3282921143
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't want to revert https://github.com/NixOS/nixpkgs/commit/34f9c7ae4fe62935c8480b30ea899d0aee27738b, we could update click in `python3Packages`, patch the amqp repl out of celery, and add a top-level `celery` package that uses an overridden version of click and removes said patch.
