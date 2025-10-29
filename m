From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Wed, 29 Oct 2025 11:12:04 +0000
Message-ID: <456672.c3460975643@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#issuecomment-3460975643
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not sure there's a consensus on this, tbh. Putting it in two derivations is gonna compile a lot of things multiple times unnecessarily. That's why #440535 put it both in one derivation.

Maybe put a `packages` in the top level derivation for `bencher` that can be overridden?
