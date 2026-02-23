From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox_decrypt: 1.1.1 -> 1.1.3
Date: Mon, 23 Feb 2026 13:35:19 +0000
Message-ID: <493279.c3944826711@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279#issuecomment-3944826711
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schnusch a mix of [historical](https://github.com/unode/simpletap) and UX reasons. Each of our `*.t` files is a standalone test that follows the [*Test Anything Protocol*](https://en.wikipedia.org/wiki/Test_Anything_Protocol).

The custom runner understands this protocol and conveniently aggregates these tests which can go from unit-level to user/integration-level.
