From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetring: init at 0.32; debian-archive-keyring: init at 2025.1
Date: Thu, 06 Aug 2026 13:42:58 +0000
Message-ID: <536708.c5205432633@nixpkgs.nixlore.dev>
In-Reply-To: <536708@nixpkgs.nixlore.dev>
References: <536708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536708#issuecomment-5205432633
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplified the debian-archive-keyring install script by using DESTDIR + `mv`
