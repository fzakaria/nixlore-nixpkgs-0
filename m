From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surfer: panic on standalone Linux "Found no glutin configs matching the template"
Date: Thu, 17 Jul 2025 16:54:39 +0000
Message-ID: <426049.c3084761148@nixpkgs.nixlore.dev>
In-Reply-To: <426049@nixpkgs.nixlore.dev>
References: <426049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426049#issuecomment-3084761148
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surfer is an OpenGL application. You can not launch an OpenGL nix application with `<name>` command. Try NixGL wrapper.
```
nix-shell -p surfer
nix run --impure github:nix-community/nixGL -- surfer
```
