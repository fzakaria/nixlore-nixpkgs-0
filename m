From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.guidata: 3.13.4 -> 3.14.2; fix tests
Date: Thu, 26 Feb 2026 17:42:33 +0000
Message-ID: <494421.c3968167632@nixpkgs.nixlore.dev>
In-Reply-To: <494421@nixpkgs.nixlore.dev>
References: <494421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494421#issuecomment-3968167632
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gbuild` has been broken since v3.13, from what I can tell. I'd just merge this as-is to avoid mucking up hydra with hung tests.
