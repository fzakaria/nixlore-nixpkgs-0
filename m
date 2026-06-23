From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.2
Date: Tue, 23 Jun 2026 21:49:13 +0000
Message-ID: <534711.c4783777870@nixpkgs.nixlore.dev>
In-Reply-To: <534711@nixpkgs.nixlore.dev>
References: <534711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711#issuecomment-4783777870
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on my personal derivation i required `glib-networking` in buildInputs for the app to work: https://gitlab.com/fazzi/azzipkgs/-/blob/cd06d18fa4851ad24ba2f27738fdc799f192944b/pkgs/stremio-linux-shell.nix#L29 , else it was like the below

https://github.com/user-attachments/assets/9f210784-c664-4678-b611-888ec69b4c3c
