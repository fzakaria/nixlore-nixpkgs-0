From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 15 Jan 2026 00:14:06 +0000
Message-ID: <451424.c3752281712@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3752281712
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke the parsing of repology (https://github.com/repology/repology-updater/issues/1565) as they expect `pname` and `version` to always to present.
