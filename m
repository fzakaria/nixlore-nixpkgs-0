From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: minor refactor
Date: Thu, 02 Jul 2026 14:57:36 +0000
Message-ID: <537519.c4867138705@nixpkgs.nixlore.dev>
In-Reply-To: <537519@nixpkgs.nixlore.dev>
References: <537519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537519#issuecomment-4867138705
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the actual intent here? I see some value in the cleanup, but I'd like to see the rationale.

Two reasons:
- It simplifies the code — that’s pretty obvious.
- I have no `extraConfig` to apply, yet it spits out four empty folders in `/etc/pipewire`, which I don’t want.
