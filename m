From: "Fumesover" <Fumesover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exoscale-cli: 1.93.0 -> 1.95.2
Date: Wed, 24 Jun 2026 05:39:22 +0000
Message-ID: <534715.c4786235751@nixpkgs.nixlore.dev>
In-Reply-To: <534715@nixpkgs.nixlore.dev>
References: <534715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534715#issuecomment-4786235751
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's going into staging because it depends on
https://github.com/NixOS/nixpkgs/pull/527289 which bumps golang to 1.26.4
(mandatory for the package to be updated)
