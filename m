From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Mon, 13 Oct 2025 11:03:54 +0000
Message-ID: <451301.c3397021173@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#issuecomment-3397021173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should fix the code instead of disabling Werror. You can modify the code using customSourceBuilders or modify the https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix file
