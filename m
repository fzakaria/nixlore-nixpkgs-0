From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: distribute the SKILL.md file
Date: Wed, 29 Jul 2026 09:16:21 +0000
Message-ID: <546881.r4806235287@nixpkgs.nixlore.dev>
In-Reply-To: <546881@nixpkgs.nixlore.dev>
References: <546881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546881#pullrequestreview-4806235287
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The current package-specific path under `$out/share/herdr/skills` looks good to me. Consumers can point their skill loader at it explicitly, as shown in the PR description, so I don't think an additional `$out/skills` symlink is necessary without a broader nixpkgs convention for skill locations.

Reviewed-by: kevinpita <kevinpita@users.noreply.github.com>
