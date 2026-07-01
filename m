From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: 2.2.0 -> 3.0.1
Date: Wed, 01 Jul 2026 18:55:48 +0000
Message-ID: <537461.c4859115870@nixpkgs.nixlore.dev>
In-Reply-To: <537461@nixpkgs.nixlore.dev>
References: <537461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537461#issuecomment-4859115870
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sandboxed darwin build failure is triggered by bindgen not finding libclang, I suspect adding `rustPlatform.bindgenHook` will fix it. The build did pass for me unsandboxed.

Edit: Hm, even in relaxed and strict sandbox, the buildPhase passes for me.
