From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dunst: generate config in INI instead of TOML
Date: Mon, 27 Apr 2026 14:29:30 +0000
Message-ID: <513634.c4327795991@nixpkgs.nixlore.dev>
In-Reply-To: <513634@nixpkgs.nixlore.dev>
References: <513634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513634#issuecomment-4327795991
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks as soon as you try to use colors. Colors start with # which is a comment in ini. https://github.com/NixOS/nixpkgs/pull/513983#event-24903261112 fixes this by using gitIni which uses quotes around strings.
