From: "june128" <june128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: `acme-order-renew-<domain>.service` fails due to transitive dependency failing
Date: Sat, 03 Oct 2026 17:05:38 +0000
Message-ID: <568267.c5971413264@nixpkgs.nixlore.dev>
In-Reply-To: <568267@nixpkgs.nixlore.dev>
References: <568267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568267#issuecomment-5971413264
X-GitHub-Login: june128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see. Couldn't the account creation also be moved into a dedicated service, so no one specific certificate is responsible for creating the account initially?
