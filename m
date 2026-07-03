From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.skanpage: enable all tesseract languages by default
Date: Fri, 03 Jul 2026 12:33:09 +0000
Message-ID: <538089.c4876290282@nixpkgs.nixlore.dev>
In-Reply-To: <538089@nixpkgs.nixlore.dev>
References: <538089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538089#issuecomment-4876290282
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. My original issue was that I saw that OCR is possible but no languages were available so I could not use it.  What do you think:
- keep current state
- select the same languages as the paperless nixos module does by default (gives also 2.2 GiB, so negligible increase?): https://github.com/NixOS/nixpkgs/blob/49951091aad9219dcc6bfc422eb554114efd98e8/nixos/modules/services/misc/paperless.nix#L267
