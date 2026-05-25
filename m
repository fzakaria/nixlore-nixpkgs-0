From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Mon, 25 May 2026 00:12:27 +0000
Message-ID: <447868.r4353644556@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#pullrequestreview-4353644556
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like the most sensible solution to keep the `nrf-command-line-tools` working.

Anybody that wants to keep the UI parts in nixpkgs should probably just contact Segger and tell them to fix their ancient software or release command line tooling that does not depend on Qt at all.

Using old nixpkgs version or moving this into its own shell/flake should always be possible as well.

Reviewed-by: FlorianFranzen <FlorianFranzen@users.noreply.github.com>
