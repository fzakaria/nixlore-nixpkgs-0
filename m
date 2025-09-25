From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: Recent update breaks yubioath-flutter
Date: Thu, 25 Sep 2025 22:37:08 +0000
Message-ID: <442315.c3336143851@nixpkgs.nixlore.dev>
In-Reply-To: <442315@nixpkgs.nixlore.dev>
References: <442315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442315#issuecomment-3336143851
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the temporary fix is to just override `yubikey-manager` and leave `yubioath-flutter` alone.

Override in an overlay, yes. The change will propagate to `yubioath-flutter`.
