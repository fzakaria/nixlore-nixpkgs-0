From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glances exposes the REST API without authentication
Date: Sat, 11 Apr 2026 03:22:26 +0000
Message-ID: <508658.c4228061474@nixpkgs.nixlore.dev>
In-Reply-To: <508658@nixpkgs.nixlore.dev>
References: <508658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508658#issuecomment-4228061474
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the commit which looks like it will likely apply cleanly as a patch: https://github.com/nicolargo/glances/commit/fb0263af0c2d06f87667eb804bc8e147f243aa5c

For what it's worht, it doesn't change the default behaviour and just emits a warning.
