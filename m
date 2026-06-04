From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: balatro
Date: Thu, 04 Jun 2026 17:22:50 +0000
Message-ID: <527857.c4624557829@nixpkgs.nixlore.dev>
In-Reply-To: <527857@nixpkgs.nixlore.dev>
References: <527857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527857#issuecomment-4624557829
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The input `src` will never be null since it will either take it as the actual source or it will interpreted as the `src` package. Said package has been removed. The condition where it tells you to download the source will never be hit.

https://github.com/NixOS/nixpkgs/blob/aec806d5507b91ca6e1ddb197549b3128eb10eac/pkgs/top-level/aliases.nix#L2035
