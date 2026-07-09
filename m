From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Thu, 09 Jul 2026 12:12:05 +0000
Message-ID: <536668.r4662796898@nixpkgs.nixlore.dev>
In-Reply-To: <536668@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#pullrequestreview-4662796898
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've had good experience without an AGENTS.md instructing the agent how to work inside the Nix ecosystem and I'd like my agents to not get prompt-injected with overly verbose guidelines, half of which duplicate what I would've written anyway in my system instructions or initial task prompt, with the other half potentially hampering the agent's autonomy in cases where it could solve the task by itself or making it second-guess me and my judgement.

I think writing a good AGENTS.md should fall upon those who actually need it. As presented in this PR, it's just a waste of [tokens](https://arxiv.org/abs/2602.11988) and approximately 4.23 KB of disk space.

In the current form, or as presented in #534657, as an agent operator, I would strongly consider *disabling* AGENTS.md ingestion when working on Nixpkgs by either turning it off in the harness or masking the file by making it unreadable or deleting it.
