From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 1.0.1 -> 1.1.0
Date: Tue, 18 Nov 2025 17:11:45 +0000
Message-ID: <462874.c3548706885@nixpkgs.nixlore.dev>
In-Reply-To: <462874@nixpkgs.nixlore.dev>
References: <462874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462874#issuecomment-3548706885
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ⏩ 1 package marked as broken and skipped:

Ah, yes. That requires `unfree` for `unrar`, which was rightfully removed from the test for legal reasons (hydra builds) in cf545496603818c61fba1ef2c4811e1d67476812.
