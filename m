From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.merkuro: Default binary is wrong
Date: Tue, 03 Feb 2026 12:56:05 +0000
Message-ID: <486543.c3841152716@nixpkgs.nixlore.dev>
In-Reply-To: <486543@nixpkgs.nixlore.dev>
References: <486543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486543#issuecomment-3841152716
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround, please use nix shell nixpkgs#kdePackages.merkuro --command merkuro-{calendar,contact,mail} to run the correct binary directly.

Thanks, I already did I just don't think that the expected behavior should be a `Not found` error, as this might be confusing to users.
