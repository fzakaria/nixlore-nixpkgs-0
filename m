From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Fri, 12 Jun 2026 14:15:36 +0000
Message-ID: <512341.c4692086578@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4692086578
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the complexity of the update process, it seems like modules should also be split between 0.15 and 0.16

I.e `services.stalwart_0_16.enable`, `services.stalwart_0_15.enable`, with `services.stalwart` aliased to `services.stalwart_0_15`
