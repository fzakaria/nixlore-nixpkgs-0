From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: passthru tests failure, settings.php isn't writeable
Date: Mon, 23 Nov 2026 01:18:09 +0000
Message-ID: <591849.c7089035791@nixpkgs.nixlore.dev>
In-Reply-To: <591849@nixpkgs.nixlore.dev>
References: <591849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591849#issuecomment-7089035791
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just kinda dependency hell trying to clearly define all of the mutable vs immutable parts of Drupal and align them with what nix wants to do-- there's almost always a corner case that breaks the whole system, re this issue.
