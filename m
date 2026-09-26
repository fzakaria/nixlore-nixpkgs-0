From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlit-tui: dependency paramiko v4.0.0 onwards breaks SSH tunneling support
Date: Sat, 26 Sep 2026 06:29:01 +0000
Message-ID: <566760.c5843903812@nixpkgs.nixlore.dev>
In-Reply-To: <566760@nixpkgs.nixlore.dev>
References: <566760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566760#issuecomment-5843903812
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to pin the `paramiko` dependency explicitly for `sqlit-tui` only? If not, then this package is partially broken and will remain broken. The `sqlit` stance is to use compatible versions only (https://github.com/Maxteabag/sqlit/pull/217/changes).

Yes, you can even do that yourself for the time being, though unfortunately, it's a bit more contrived for python libraries and applications. See https://wiki.nixos.org/wiki/Overlays#Python_Packages_Overlay for an example.
