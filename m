From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: change default keyType to ec384 (P-384)
Date: Fri, 04 Dec 2026 07:55:23 +0000
Message-ID: <597121.c7405268665@nixpkgs.nixlore.dev>
In-Reply-To: <597121@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121#issuecomment-7405268665
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reverts the change https://github.com/NixOS/nixpkgs/pull/83121 made content-wise.

That pull request says the setting only affects new keys and won't regenerate them, but your release-note change claims this will regenerate everything by default - I assume you tested but might be good to confirm?

(I also agree with the comment back then that'd we'd just as well leave the default up to lego, but given they've changed their default to ec256 I guess we're set to keep this in here..)
