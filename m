From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 18:19:16 +0000
Message-ID: <544393.c5373641173@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5373641173
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream nix module predates sleep inhibition. The service used for the non-nixos path is here: https://github.com/hgaiser/moonshine/blob/main/dist/moonshine%40.service#L7

EDIT: Not sure about "predates", but it's a third party contribution whereas the service file is from the main author, so arguably more authoritative.
