From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault-agent: make the start limit overridable
Date: Tue, 01 Sep 2026 13:17:16 +0000
Message-ID: <557337.r5078492058@nixpkgs.nixlore.dev>
In-Reply-To: <557337@nixpkgs.nixlore.dev>
References: <557337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557337#pullrequestreview-5078492058
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra the API designs of `nixos/consul-template` and `nixos/vault-agent` are by definition flawed. Especially because their use-cases, thread-models and implementations are broader than other NixOS services. If you are already poking into internals with `systemd.services.vault-agent-<name>`, then what's the issue with `lib.mkForce` for your specific use-case?
