From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Wed, 21 Oct 2026 20:14:53 +0000
Message-ID: <569846.rc4341489077@nixpkgs.nixlore.dev>
In-Reply-To: <569846.rc4326163784@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.rc4326163784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4341489077
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix

To be honest, I was under the impression that the whole point of `buildInputs` is to make things available at runtime (contrasted with `nativeBuildInputs`)?
