From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 29 Apr 2026 05:09:19 +0000
Message-ID: <467398.c4340974713@nixpkgs.nixlore.dev>
In-Reply-To: <467398@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#issuecomment-4340974713
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can inherit the language packs option from Firefox as Librewolf requires their language packs to be patched with their additional translations. They created a patch so the official language packs will automatically be removed due to them causing issues with the permission system. Also see #509190 for more context.
