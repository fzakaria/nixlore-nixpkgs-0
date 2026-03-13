From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 13 Mar 2026 15:20:11 +0000
Message-ID: <499574.c4055949829@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4055949829
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related discussion: #83432. I'll need to confirm whether this re-introduces the regression reported by @Ma27 on https://github.com/NixOS/nixpkgs/pull/67332#issuecomment-604145869, but haven't used that infrastructure before. Given that the current `nsenter`-based approach causes real issues and headaches too (see #43652), the suggested `--no-systemd` might be a good compromise.

I'll convert this back to a draft PR up until I've confirmed that this either doesn't break NixOps or implemented a workaround; it shouldn't be merged yet.
