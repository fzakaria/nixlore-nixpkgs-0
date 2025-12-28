From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_cli: init at 0.1.0-alpha.2
Date: Sun, 28 Dec 2025 16:28:41 +0000
Message-ID: <474806.c3694868105@nixpkgs.nixlore.dev>
In-Reply-To: <474806@nixpkgs.nixlore.dev>
References: <474806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474806#issuecomment-3694868105
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `bevy_lint`, i do have a local package lying around that sort-of works (I think, haven't had time to properly test it), but it depends on https://github.com/oxalica/rust-overlay/ for nightly support and afaik there's no good way to use it in nixpkgs, so I agree that it probably doesn't make sense to package `bevy_lint` here yet.

I'll still post my attempt at packaging it, in case anyone wants to package it locally themselves: https://gist.github.com/feathecutie/96240537335704a1dbefe36e1056715f
