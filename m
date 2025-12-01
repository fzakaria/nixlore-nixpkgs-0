From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: Add versionCheckHook
Date: Mon, 01 Dec 2025 13:56:47 +0000
Message-ID: <464619.c3596690726@nixpkgs.nixlore.dev>
In-Reply-To: <464619@nixpkgs.nixlore.dev>
References: <464619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464619#issuecomment-3596690726
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon Reverted in #466821. There's no `-graphics` at the end of https://github.com/ayosec/alacritty/blob/graphics/alacritty/Cargo.toml#L3 so no way to add that in the Nix definition at the `versionCheckHook` level.
