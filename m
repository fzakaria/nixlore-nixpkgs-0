From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Fri, 02 Jan 2026 19:31:53 +0000
Message-ID: <474702.c3706087037@nixpkgs.nixlore.dev>
In-Reply-To: <474702@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#issuecomment-3706087037
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also personally prefer to have empty lines between attributes passed to `buildDunePackage`. Kind of clustering attributes that belong together semantically. e.g. between `doCheck` and `checkInputs` I wouldn't put a whitespace but between `src` and `buildInputs` I certainly would. You will see that style all over nixpkgs.
