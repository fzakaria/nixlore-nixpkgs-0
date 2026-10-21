From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pki: distrust various roots with compromised intermediates
Date: Wed, 21 Oct 2026 22:22:59 +0000
Message-ID: <576390.c6327857259@nixpkgs.nixlore.dev>
In-Reply-To: <576390@nixpkgs.nixlore.dev>
References: <576390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576390#issuecomment-6327857259
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Comodo AAA Services root` was already only trusted for emailProtection, and AFAIK the insecure intermediate certificates only apply to serverAuth. If there's software in Nixpkgs that doesn't respect the `Trusted for:` blocks, that seems like an issue that should be fixed separately.
