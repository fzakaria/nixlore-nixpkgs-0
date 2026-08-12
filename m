From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: unpin gcc13 for cuda
Date: Wed, 12 Aug 2026 11:22:25 +0000
Message-ID: <551729.c5266038458@nixpkgs.nixlore.dev>
In-Reply-To: <551729@nixpkgs.nixlore.dev>
References: <551729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551729#issuecomment-5266038458
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, should we pin gcc 15 then instead, given we might upgrade to gcc 16 in the next couple months? or should we handle it when the time comes? i suppose we don't pin an llvm version even though we'll likely upgrade to llvm 22 soon as well.
