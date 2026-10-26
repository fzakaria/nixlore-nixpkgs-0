From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/podman: `virtualisation.podman.defaultNetwork.settings` written to a path podman no longer reads
Date: Mon, 26 Oct 2026 22:54:45 +0000
Message-ID: <574549.c6429259275@nixpkgs.nixlore.dev>
In-Reply-To: <574549@nixpkgs.nixlore.dev>
References: <574549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574549#issuecomment-6429259275
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NyCodeGHG Are you on NixOS 26.05 ? I updated to latest nixpkgs for this channel and the problem is still present.

`podman network inspect podman | grep dns_enabled` still shows `false`.
