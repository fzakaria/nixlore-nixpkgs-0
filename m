From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Sun, 16 Aug 2026 15:32:14 +0000
Message-ID: <528976.rc3792108000@nixpkgs.nixlore.dev>
In-Reply-To: <528976.patch.5a9d56c9793a@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev> <528976.patch.5a9d56c9793a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#discussion_r3792108000
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix

Would it be better to use `lib.getExe aapt`?
