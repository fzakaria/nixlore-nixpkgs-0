From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 16:14:40 +0000
Message-ID: <451380.rc2478714412@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2478473808@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2478473808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2478714412
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
> @@ -1,44 +0,0 @@
> -{

Ah, no, you're right. The README of mprisify says it's drop-in, but I suppose the imports would still need to be changed.
