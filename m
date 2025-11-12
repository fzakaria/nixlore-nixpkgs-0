From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-experimental: 0.3.4 -> 0.4.0
Date: Wed, 12 Nov 2025 17:59:01 +0000
Message-ID: <460914.c3523197858@nixpkgs.nixlore.dev>
In-Reply-To: <460914@nixpkgs.nixlore.dev>
References: <460914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460914#issuecomment-3523197858
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @natsukium @sarahec I need langchain-classic for running unit test.
> 
> Can you add it ? or i need to create new PR ?
> 
> Info: https://github.com/langchain-ai/langchain-experimental/blob/5ec0c48b51494c73375031bf9ae6c0244bdefa51/libs/experimental/pyproject.toml#L31

I'm happy to create it for you. I'll give you the PR number when I'm done.

UPDATE: It's in https://github.com/NixOS/nixpkgs/pull/461021. But `pyarrow` is currently broken so this won't build. @veprbl @cpcloud could you investigate?
