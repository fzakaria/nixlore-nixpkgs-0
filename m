From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulsar-client: disable tests that require a broker
Date: Mon, 09 Nov 2026 23:31:05 +0000
Message-ID: <585565.c6754326884@nixpkgs.nixlore.dev>
In-Reply-To: <585565@nixpkgs.nixlore.dev>
References: <585565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585565#issuecomment-6754326884
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.pulsar-client.x86_64-linux/all reveals that the build used to succeed before, and it was not a eg. python-updates bump that broke it, meaning the package in it's current state likely had a working check phase before
