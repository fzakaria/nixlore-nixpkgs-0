From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Fri, 07 Nov 2025 16:39:40 +0000
Message-ID: <453904.c3503577833@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3503577833
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems pkgs.tests need to be queued manually same as for passthru tests.
https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests

the `agda` subsystem in nixpkgs documents this fact in their maintainer guides. Can you add "how to run tests" to the readme of the fetcher?
