From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: 8.4.21 -> 8.4.26
Date: Tue, 24 Mar 2026 09:02:01 +0000
Message-ID: <502681.c4116499204@nixpkgs.nixlore.dev>
In-Reply-To: <502681@nixpkgs.nixlore.dev>
References: <502681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502681#issuecomment-4116499204
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont have an `aarch64-darwin` machine so i dont know how else i can help other than just disabling this test in `aarch64-darwin`.

This should be done in another PR. I don't know much about onnxruntime but looking at its source in nixpkgs I'm afraid it will rebuild a lot of packages if we do it here.
