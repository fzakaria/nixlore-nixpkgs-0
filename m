From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Sun, 13 Sep 2026 20:35:37 +0000
Message-ID: <488117.c5655956594@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-5655956594
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm setting up local inference and naturally encountering this use case of needing multiple llama-cpp services in parallel. This PR, if it had been merged, would probably have answered my use case.
BTW, I see that we have [modular services](https://nixos.org/manual/nixos/stable/#modular-services) now, and it seems that another way that would have answered my use case would have been if the llama-cpp service had been a modular service (saying this without having read/understood the docs in depth, so maybe there's a catch).
