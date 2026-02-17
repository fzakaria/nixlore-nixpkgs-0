From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet-core: init at 0.1.118
Date: Tue, 17 Feb 2026 17:26:36 +0000
Message-ID: <489041.c3916027429@nixpkgs.nixlore.dev>
In-Reply-To: <489041@nixpkgs.nixlore.dev>
References: <489041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489041#issuecomment-3916027429
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, there is an open PR to rename the current `freenet` to `hyphanet`:

- https://github.com/NixOS/nixpkgs/pull/429858

Maybe you want to wait until that is merged, then you could have the name `freenet` if this suits you better. The NixOS module `services.freenet` should not be used though, at least for one release cycle, as that allows users to switch over to `services.hyphanet`.
