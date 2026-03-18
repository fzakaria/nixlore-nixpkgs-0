From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webdump: init at 0.2
Date: Wed, 18 Mar 2026 19:14:38 +0000
Message-ID: <501026.rc2955679429@nixpkgs.nixlore.dev>
In-Reply-To: <501026.patch.3e6f83e9245b@nixpkgs.nixlore.dev>
References: <501026@nixpkgs.nixlore.dev> <501026.patch.3e6f83e9245b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501026#discussion_r2955679429
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdump/package.nix b/pkgs/by-name/we/webdump/package.nix

There should be a comma at the end of here, make sure to format your files with nixfmt (you can use `nixfmt-tree`)
```suggestion
  stdenv,
```
