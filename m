From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl's curl/* User-Agent gets 403 from crates.io, breaking cargo vendor fetches
Date: Tue, 01 Sep 2026 03:27:10 +0000
Message-ID: <558620.c5488453499@nixpkgs.nixlore.dev>
In-Reply-To: <558620@nixpkgs.nixlore.dev>
References: <558620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558620#issuecomment-5488453499
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed in #525067 a few months ago. There were also a few more tweaks since then. As mentioned in https://github.com/poodle64/thoth/pull/168#issuecomment-5488356351, your Nixpkgs is out of date. Please reopen if this still reproduces on latest Nixpkgs.
