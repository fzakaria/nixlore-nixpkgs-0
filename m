From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ankiAddons.image-occlusion-enhanced: init at version 1.4.0
Date: Sun, 07 Dec 2025 15:33:35 +0000
Message-ID: <468582.c3622329352@nixpkgs.nixlore.dev>
In-Reply-To: <468582@nixpkgs.nixlore.dev>
References: <468582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468582#issuecomment-3622329352
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed everything you pointed out. But when I try to build the package with `nix-build -A ankiAddons.image-occlusion-enhanced` from the root of nixpkgs, I'm getting the following error:
```
error: attribute 'image-occlusion-enhanced' in selection path 'ankiAddons.image-occlusion-enhanced' not found
```
Seems like this is cause for concern, so just wanted to know how I could fix this.
