From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Tue, 20 Oct 2026 14:29:48 +0000
Message-ID: <569846.rc4326163784@nixpkgs.nixlore.dev>
In-Reply-To: <569846.patch.b92b763bf365@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.patch.b92b763bf365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4326163784
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix

I believe this are also required at runtime. Probably enough to wrap the PATH for `fluxer_gateway` and `fluxer_gateway-entrypoint` with `--prefix PATH : ${runtimePath}`?
