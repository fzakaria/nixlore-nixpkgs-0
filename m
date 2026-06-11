From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: v260.2 -> v261
Date: Thu, 11 Jun 2026 11:26:01 +0000
Message-ID: <525195.c4680026753@nixpkgs.nixlore.dev>
In-Reply-To: <525195@nixpkgs.nixlore.dev>
References: <525195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525195#issuecomment-4680026753
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Todos

Must:

- Set `MinimumUptimeSec=` to something lower than 15s for our tests, maybe 1s

Optional:

- Enable `systemd-tpm2-swtpm.service`
- Enable `systemd-pcrosseparator.service`, note that this will break existing Measured Boot implementations and thus needs a migration path. Cannot just be globally enabled.
