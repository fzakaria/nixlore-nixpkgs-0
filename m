From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymodbus: 3.11.1 -> 3.11.2
Date: Sat, 27 Sep 2025 19:56:18 +0000
Message-ID: <442189.c3342008970@nixpkgs.nixlore.dev>
In-Reply-To: <442189@nixpkgs.nixlore.dev>
References: <442189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442189#issuecomment-3342008970
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to start server [Errno 1] error while attempting to bind on address ('127.0.0.1', 0): [errno 1] operation not permitted
> 
> @sikmir Not a permissions/sandboxing issue?

Yes, please add `__darwinAllowLocalNetworking = true;` to fix it.
