From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot --flake fails in systemd.unit=rescue.target, but manual switch-to-configuration boot works
Date: Thu, 11 Jun 2026 08:57:09 +0000
Message-ID: <495490.c4678873724@nixpkgs.nixlore.dev>
In-Reply-To: <495490@nixpkgs.nixlore.dev>
References: <495490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495490#issuecomment-4678873724
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a regression introduced in `26.05`, as I'm not experience it with `25.11` until upgraded.
Commit https://github.com/NixOS/nixpkgs/commit/0d7de04c0c246ea33ee9c4764781be9752c29bf1 of PR #435781 and this might be related: https://github.com/asterinas/asterinas/pull/2733
