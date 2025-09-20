From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: tests: Ensure end-user DHCPv6-PD log message is recorded
Date: Sat, 20 Sep 2025 15:13:34 +0000
Message-ID: <444576.c3315043497@nixpkgs.nixlore.dev>
In-Reply-To: <444576@nixpkgs.nixlore.dev>
References: <444576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444576#issuecomment-3315043497
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't fix anything, it's just a simple "at this point - we should see this log message". The motivation of which came when a NixOS upgrade 'broke' IPv6 on my router (which had been working fine just before).
