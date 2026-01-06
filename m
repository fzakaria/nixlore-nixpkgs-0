From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-init: silently skips configured boot-time scripts
Date: Tue, 06 Jan 2026 16:54:32 +0000
Message-ID: <474445.c3715482169@nixpkgs.nixlore.dev>
In-Reply-To: <474445@nixpkgs.nixlore.dev>
References: <474445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474445#issuecomment-3715482169
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerUpCommands should really be executed in a systemd service. If its good enough for resume it's good enough for a normal boot as well. Ideally we would do that and not need the assertion in the nixos-init module.
