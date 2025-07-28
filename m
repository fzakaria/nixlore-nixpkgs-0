From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Mon, 28 Jul 2025 16:47:23 +0000
Message-ID: <427953.c3128116439@nixpkgs.nixlore.dev>
In-Reply-To: <427953@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#issuecomment-3128116439
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most likely need `__darwinAllowLocalNetworking = true;` to build on darwin machines with sandbox set to true

hmm, do I need to add that? Hydra uses a relaxed sandbox in darwin.
