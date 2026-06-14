From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Sun, 14 Jun 2026 02:02:26 +0000
Message-ID: <519111.c4700406565@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4700406565
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an announcement recently from CodeWeavers about CrossOver 27. It will be ARM64 on macOS 27 and not using Rosetta 2 for Intel applications (see https://discourse.nixos.org/t/x86-64-darwin-removal-and-wine/77532/6 for a link to the announcement as well as some of the possible entitlements that may make this possible).

I reopened https://github.com/NixOS/nixpkgs/issues/524221 because we should be able to build Wine for aarch64-darwin. I’m currently building it to see if adding those entitlements is enough. Does DXMT support aarch64-darwin?

Otherwise, I expect x86_64-darwin support to be dropped in one of the coming staging-next cycles. I thought @emilazy was going to do it for this one, but I don’t think it happened.
