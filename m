From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.38.5 -> 1.41.2
Date: Thu, 04 Sep 2025 14:48:29 +0000
Message-ID: <440179.c3254091633@nixpkgs.nixlore.dev>
In-Reply-To: <440179@nixpkgs.nixlore.dev>
References: <440179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440179#issuecomment-3254091633
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can upgrade it to latest version. nix-update moon

Correct hashes:
```nix
 version = "1.40.1";

  src = fetchFromGitHub {
    owner = "moonrepo";
    repo = "moon";
    tag = "v${finalAttrs.version}";
    hash = "sha256-oH/sQrHsfmO0JHOcA9axdAU2fXAACoE0WarNRiChc7I=";
  };

  cargoHash = "sha256-BUNaljRlZa3yTU+SMtxJRKhWEGUAg4Eo9p5d/tD56SI=";
```
