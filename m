From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snapserver: Deprecated and broken config options
Date: Mon, 01 Dec 2025 04:08:38 +0000
Message-ID: <466173.c3594445966@nixpkgs.nixlore.dev>
In-Reply-To: <466173@nixpkgs.nixlore.dev>
References: <466173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466173#issuecomment-3594445966
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

> I disagree about enabling the optional HTTP server by default

In the [snapcast default config](https://github.com/badaix/snapcast/blob/2ddbdf8f9af897adbf542822dd45479b4d5bdad2/server/etc/snapserver.conf#L14) that is used as a reference for the settings, it states `default values are commented` and the http server is commented as true meaning it is enabled by default. Now, nix is forcing it to default to false instead of the default value snapcast provides.
