From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/blackbox-exporter: migrate to rfc42
Date: Sat, 11 Oct 2025 18:10:21 +0000
Message-ID: <448852.c3393558627@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852#issuecomment-3393558627
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using envsubst would mean that the configuration file can not be validated at build time anymore.
