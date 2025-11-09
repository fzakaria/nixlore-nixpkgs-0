From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 18:48:57 +0000
Message-ID: <458241.c3508676007@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3508676007
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3.pkgs.curl-cffi` builds on master (x86_64-linux), so what's the point of this PR? Enabling the websocket tests? It doesn't look like it should be part of ZHF.

A lot of packages build on x86_64-linux that break on other platforms (see the Hydra link that kicked this off: https://hydra.nixos.org/build/311365966 -- it was a build failure in Hydra, thus ZHF).

re: @lexi_forest relaxing the websockets dependency, see https://github.com/lexiforest/curl_cffi/issues/657 that documents failures on aarch64-darwin.
