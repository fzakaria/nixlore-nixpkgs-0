From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: don't generate completions for configuration.nix(5)
Date: Thu, 09 Apr 2026 19:24:19 +0000
Message-ID: <508401.c4216949722@nixpkgs.nixlore.dev>
In-Reply-To: <508401@nixpkgs.nixlore.dev>
References: <508401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508401#issuecomment-4216949722
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels like doing `lib.subtractLists` would be unnecessary complexity here. Maybe a simple `filter` if the option is set?
