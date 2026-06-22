From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lerobot: unbreak tests on darwin
Date: Mon, 22 Jun 2026 00:03:55 +0000
Message-ID: <533703.c4763706942@nixpkgs.nixlore.dev>
In-Reply-To: <533703@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703#issuecomment-4763706942
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shocking news: one of my remote builders had sandbox off!

`test_get_last_item_multiple_items_with_torch_queue` flakes for me under heavy load so disabling
