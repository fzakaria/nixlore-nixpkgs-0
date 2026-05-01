From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] grocy: 4.5.0 -> 4.6.0
Date: Fri, 01 May 2026 09:25:40 +0000
Message-ID: <501319.c4358690989@nixpkgs.nixlore.dev>
In-Reply-To: <501319@nixpkgs.nixlore.dev>
References: <501319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501319#issuecomment-4358690989
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mdaniels5757 , sorry for the ping, but it appears this PR has broken grocy due to a hash mismatch on `vendorHash`. Not sure how that happened :thinking: Bisect leads to this PR as expected.

Failure on hydra: https://hydra.nixos.org/build/327770874

Could you review and merge https://github.com/NixOS/nixpkgs/pull/515350 ?
