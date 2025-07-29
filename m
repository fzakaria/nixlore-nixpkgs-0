From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Tue, 29 Jul 2025 08:12:38 +0000
Message-ID: <427953.c3131201868@nixpkgs.nixlore.dev>
In-Reply-To: <427953@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#issuecomment-3131201868
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess allow local networking is not the cause then…

Some other package disabled tests for darwin (not sure if its the same cause but might be relevant):

https://github.com/NixOS/nixpkgs/blob/3cdf311eb5e1fbf698b2270f41c19477601991e1/pkgs/by-name/op/openutau/package.nix#L60
