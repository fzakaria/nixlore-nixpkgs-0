From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: don't link `/etc/xdg/` uncoditionally
Date: Tue, 23 Jun 2026 09:44:08 +0000
Message-ID: <530382.c4777884972@nixpkgs.nixlore.dev>
In-Reply-To: <530382@nixpkgs.nixlore.dev>
References: <530382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530382#issuecomment-4777884972
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have also broken `systemd.nixosTests.systemd-user-tmpfiles-rules` (found via bisect) which is a systemd update blocker.
