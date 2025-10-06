From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.click: 8.1.8 -> 8.2.1
Date: Mon, 06 Oct 2025 10:41:36 +0000
Message-ID: <448189.c3370982196@nixpkgs.nixlore.dev>
In-Reply-To: <448189@nixpkgs.nixlore.dev>
References: <448189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448189#issuecomment-3370982196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't like the number of packages that have to be rebuilt just to build `celery`. Maybe we shouldn't add the top-level attribute and let our users override click if they need the AMQP REPL?

I went for that. We can always add back 44c514f2161a00d256c783beafa0c35f28d9515b if we need a top-level celery.
