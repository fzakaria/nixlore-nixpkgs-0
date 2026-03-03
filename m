From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: split into caido-cli and caido-desktop
Date: Tue, 03 Mar 2026 18:28:24 +0000
Message-ID: <492185.c3992836819@nixpkgs.nixlore.dev>
In-Reply-To: <492185@nixpkgs.nixlore.dev>
References: <492185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492185#issuecomment-3992836819
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address the backward compatibility concern: I've added an entry to `pkgs/top-level/aliases.nix` using `warnAlias`, so `pkgs.caido` continues to work as before but emits a deprecation warning pointing users to `caido-desktop` or `caido-cli`.
