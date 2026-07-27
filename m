From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: backport regression fixes for boost.context
Date: Mon, 27 Jul 2026 19:45:13 +0000
Message-ID: <546405.c5096001303@nixpkgs.nixlore.dev>
In-Reply-To: <546405@nixpkgs.nixlore.dev>
References: <546405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546405#issuecomment-5096001303
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the nix side there's a test for the bug and we've backported the stuff in our packaging (to be backported for release binary packages point releases soon) https://github.com/NixOS/nix/pull/16197.
