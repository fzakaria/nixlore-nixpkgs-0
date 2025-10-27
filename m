From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Mon, 27 Oct 2025 10:55:00 +0000
Message-ID: <455735.c3450682927@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#issuecomment-3450682927
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered , @wolfgangwalther ,

it looks to me that this PR broke pkgs/top-level/aliases.nix file.

I get `error: undefined variable 'xproto'` error message when trying to evaluate it. Looks related to [this](https://github.com/NixOS/nixpkgs/pull/455735/files#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1798-R1820) change.
