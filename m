From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python31[34]Packages.typesense
Date: Sat, 16 May 2026 13:30:17 +0000
Message-ID: <520734.c4466996688@nixpkgs.nixlore.dev>
In-Reply-To: <520734@nixpkgs.nixlore.dev>
References: <520734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520734#issuecomment-4466996688
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/503394 is marked waiting for branch off but supposed to be backwards compatible. Could also revert a6978115aeb8f67db29b7f050df6cdf733558047 that broke things, so the version would stay the same but working on stable. I'm not sure the newer version is really needed until https://github.com/NixOS/nixpkgs/pull/516097 is merged anyway.
