From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Sun, 19 Oct 2025 02:12:25 +0000
Message-ID: <453248.c3419141946@nixpkgs.nixlore.dev>
In-Reply-To: <453248@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#issuecomment-3419141946
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here the logic seems just duplicated 3 times, so i would do a plain loop :sweat_smile:
For instance, see: https://github.com/NixOS/nixpkgs/blob/295df891a94e2f5278c0da73d1d0bf286e9e39c0/pkgs/tools/text/mdcat/default.nix#L59-L64
