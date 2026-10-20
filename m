From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Tue, 20 Oct 2026 14:36:37 +0000
Message-ID: <569846.rc4326239976@nixpkgs.nixlore.dev>
In-Reply-To: <569846.patch.b92b763bf365@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.patch.b92b763bf365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4326239976
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix

This seems to be duplicated in `gateway.nix`. A shared definition would probably be nicer.
