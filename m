From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Fri, 26 Dec 2025 21:16:37 +0000
Message-ID: <474438.r3613891858@nixpkgs.nixlore.dev>
In-Reply-To: <474438@nixpkgs.nixlore.dev>
References: <474438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474438#pullrequestreview-3613891858
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fix here would be to respect the `--file` and pass it to the `write_version_suffix` instead of ignoring when `--file` is used.
