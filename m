From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: include icon files in the derivation
Date: Sun, 05 Jul 2026 16:34:30 +0000
Message-ID: <493991.c4886753828@nixpkgs.nixlore.dev>
In-Reply-To: <493991@nixpkgs.nixlore.dev>
References: <493991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493991#issuecomment-4886753828
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat unnecessary now that I realized it is accomplished also with 
```nix
"${pkgs.lf.src}/etc/icons.example"
```
