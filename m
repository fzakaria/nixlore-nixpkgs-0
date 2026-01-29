From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix meta.mainProgram
Date: Thu, 29 Jan 2026 14:26:27 +0000
Message-ID: <484235.rc2741927336@nixpkgs.nixlore.dev>
In-Reply-To: <484235.rc2733729194@nixpkgs.nixlore.dev>
References: <484235@nixpkgs.nixlore.dev> <484235.rc2733729194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484235#discussion_r2741927336
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix

This has to stay as is, or generally be "bolt-launcher-0.20.0", otherwise the build errors.
