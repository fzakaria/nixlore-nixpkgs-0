From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: fix build with rustc 1.99
Date: Mon, 02 Nov 2026 13:06:59 +0000
Message-ID: <582164.c6577901606@nixpkgs.nixlore.dev>
In-Reply-To: <582164@nixpkgs.nixlore.dev>
References: <582164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582164#issuecomment-6577901606
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we just delete the `deny(warnings)`? this will be an eternal treadmill, and it's not worth it imo. rustc warnings are rarely a huge issue we need to report to upstream; they'll likely handle it when they upgrade. it's not really worth anyone's time to patch this every time a rustc release changes.
