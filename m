From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{gradio: 5.49.1 -> 6.1.0,gradio-client: 1.12.1 -> 2.0.1,gradio-pdf: 0.0.22 -> 0.0.23}
Date: Wed, 19 Nov 2025 03:35:01 +0000
Message-ID: <446537.c3550555386@nixpkgs.nixlore.dev>
In-Reply-To: <446537@nixpkgs.nixlore.dev>
References: <446537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446537#issuecomment-3550555386
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! I've updated `gradio` and added to the pythonRelaxDeps. Unfortunately there has been no `gradio_client` update/tag, only a (unrelated!) `@gradio/client` update, so this still won't build with a tag. I'll use the corresponding revision instead -- I've been patient enough :).
