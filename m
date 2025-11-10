From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Mon, 10 Nov 2025 22:57:10 +0000
Message-ID: <458599.c3514239778@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3514239778
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As great as it would be to bootstrap GHC via Hugs, that's something nobody has managed to do yet. MicroHs via Hugs, on the other hand, is quite easy and I already have a working version that first needed #443281 merged. You can expect a PR soon (once I rebase my branch to overwrite this drv 🙃).

@steeleduncan I assume you would like me to leave you in the package maintainer list?
