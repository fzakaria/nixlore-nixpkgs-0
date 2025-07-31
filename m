From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add jq to PATH
Date: Thu, 31 Jul 2025 11:36:36 +0000
Message-ID: <429759.r3075043895@nixpkgs.nixlore.dev>
In-Reply-To: <429759@nixpkgs.nixlore.dev>
References: <429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429759#pullrequestreview-3075043895
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The reason `jq.all` was added in 9270d7cbb6d5cab7d403819df811092713f599f8 was because we need the `dev` output to be included for `closureInfo`. As is, this change removes the `dev` output and will break the installer tests.
