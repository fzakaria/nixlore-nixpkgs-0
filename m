From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: remove /nix/store paths in macro file
Date: Sun, 11 Jan 2026 23:22:04 +0000
Message-ID: <478948.r3648764059@nixpkgs.nixlore.dev>
In-Reply-To: <478948@nixpkgs.nixlore.dev>
References: <478948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478948#pullrequestreview-3648764059
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure what you're trying to achieve here. The current behavior seems correct to me. Is there anything specific you can't do? because at the moment this commit would break package builds entirely.

There can and should be references to the nix/store, not ones where you're supposed to write (like `%{_var}`), but it currently points to `/var`.
