From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq: 8.4.0 -> 8.4.3, 9.1.2 -> 9.2.1
Date: Sun, 09 Aug 2026 15:22:44 +0000
Message-ID: <549070.c5232259390@nixpkgs.nixlore.dev>
In-Reply-To: <549070@nixpkgs.nixlore.dev>
References: <549070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549070#issuecomment-5232259390
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds the source fetcher expects the env vars `NIX_MODARTT_USERNAME` and `NIX_MODARTT_PASSWORD` to be set for the Nix build user. These variables contain your Modartt account credentials.

I have them set via `services.nix-daemon.serviceConfig.EnvironmentFile` with a file passed in with your secrets manager of choice.
