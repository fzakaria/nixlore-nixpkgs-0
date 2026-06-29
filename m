From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetring: init at 0.32; debian-archive-keyring: init at 2025.1
Date: Mon, 29 Jun 2026 21:50:39 +0000
Message-ID: <536708.c4837450536@nixpkgs.nixlore.dev>
In-Reply-To: <536708@nixpkgs.nixlore.dev>
References: <536708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536708#issuecomment-4837450536
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debian-archive-keyring binary package is in the public domain, as its just OpenPGP certs and keys.
However the other files are GPLv2+; I can add `meta.license` to `fetchFromGitLab` if relevant.
