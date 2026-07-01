From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Wed, 01 Jul 2026 19:42:48 +0000
Message-ID: <516776.c4859458151@nixpkgs.nixlore.dev>
In-Reply-To: <516776@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#issuecomment-4859458151
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you allow local networking for darwin?

Looks like it still fails with local networking allowed in a relaxed sandbox.

To my knowledge, hydra builds with the sandbox disabled, so this shouldn't be an issue.
