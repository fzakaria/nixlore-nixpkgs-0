From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Thu, 12 Mar 2026 07:30:08 +0000
Message-ID: <482534.c4044607273@nixpkgs.nixlore.dev>
In-Reply-To: <482534@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#issuecomment-4044607273
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes warnings for me because of escape sequences in the generated config file. We should probably use `C+`, not `f+`.
