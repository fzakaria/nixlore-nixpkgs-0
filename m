From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: always emit niri.service override as drop-in
Date: Fri, 15 May 2026 13:28:52 +0000
Message-ID: <520403.c4460157207@nixpkgs.nixlore.dev>
In-Reply-To: <520403@nixpkgs.nixlore.dev>
References: <520403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520403#issuecomment-4460157207
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Niri builds that install the unit straight to `share/systemd/user` (such as the upstream `niri-wm/niri` flake's overlay) end up without that symlink.

@r-vdp Maybe we should land a fix in `niri-wm/niri` instead as suggested by @bokicoder , if any other unofficial packaging of Niri won't suffer from the same issue
