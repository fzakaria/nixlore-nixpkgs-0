From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Tue, 28 Jul 2026 09:43:38 +0000
Message-ID: <543446.c5102506224@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5102506224
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>And instead marry us to nushell? I don't think adding nushell autoloads to everything is the solution here.

No, ideal solution would be shell-agnostic so we don't go through the same process with elvish, xonsh, ion and powershell. Alternatively we'd have shell-specific configuration implementations behind a common interface but that's more work.
