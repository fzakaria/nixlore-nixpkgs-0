From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: Add mainProgram
Date: Wed, 30 Jul 2025 06:54:38 +0000
Message-ID: <429533.c3135077249@nixpkgs.nixlore.dev>
In-Reply-To: <429533@nixpkgs.nixlore.dev>
References: <429533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429533#issuecomment-3135077249
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wasn't sure about that. I'm not familiar with the meta.mainPackages attribute until today, so I'm not sure what is allowed or not. Is that okay? 

I'm not familiar with udiskie's build system itself, but all the binaries were the same size from my look. I wonder if it's all just the same executable, with a different argv[0] causing different behaviour in the program? I'm not sure.
