From: "aaronwuerth" <aaronwuerth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle-ci-broker: add setting logLevel
Date: Sat, 05 Sep 2026 05:32:59 +0000
Message-ID: <559798.c5549696500@nixpkgs.nixlore.dev>
In-Reply-To: <559798@nixpkgs.nixlore.dev>
References: <559798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559798#issuecomment-5549696500
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made the change. I chose the command line option, since the environment variable might unexpectedly affect an adapter. So in the description I have mentioned that this setting sets the `RUST_LOG` environment variable.
