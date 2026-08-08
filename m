From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-cleanup: init at 0.1.0
Date: Sat, 08 Aug 2026 12:57:19 +0000
Message-ID: <550243.c5226201798@nixpkgs.nixlore.dev>
In-Reply-To: <550243@nixpkgs.nixlore.dev>
References: <550243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550243#issuecomment-5226201798
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thanks for your first contribution!

However, I would not merge this. While I welcome all kinds of contributions, I don’t think this is the right place to host the source code of your application.

I have not even looked at the source code itself, as this isn’t about its quality. I simply do not think `nixpkgs` should become a repository for arbitrary application source code, especially when that application is **not essential** to `nixpkgs` functioning properly.

I would suggest hosting the source code in a separate repository and having nixpkgs package it from there instead.

Hope you are not discouraged and understand the reasoning here.

I am going to close this PR, feel free to reopen if you believe I am wrong.
