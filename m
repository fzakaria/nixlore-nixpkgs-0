From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 3 - 2026-01-25
Date: Wed, 04 Feb 2026 20:20:07 +0000
Message-ID: <483601.c3849553820@nixpkgs.nixlore.dev>
In-Reply-To: <483601@nixpkgs.nixlore.dev>
References: <483601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483601#issuecomment-3849553820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/652c49568846f7cc9bf354c6b25950efd9c7eb5f was not supposed to be picked. I disabled the failing test because we need to support DJango 4 throughout 25.11, because it is the default Django on the default Python.
