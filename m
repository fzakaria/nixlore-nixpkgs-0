From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: run the update-users-groups script in a systemd service
Date: Tue, 06 Jan 2026 17:21:28 +0000
Message-ID: <475306.c3715594721@nixpkgs.nixlore.dev>
In-Reply-To: <475306@nixpkgs.nixlore.dev>
References: <475306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475306#issuecomment-3715594721
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we do that? Iirc nixos-enter and nixos-install still rely on the perl script.

That's the other problem with this PR. I think nixos-enter and nixos-install just call the entire activation-script, not the perl script directly.
