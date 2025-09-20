From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: tests: Ensure end-user DHCPv6-PD log message is recorded
Date: Sat, 20 Sep 2025 15:44:16 +0000
Message-ID: <444576.c3315062960@nixpkgs.nixlore.dev>
In-Reply-To: <444576@nixpkgs.nixlore.dev>
References: <444576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444576#issuecomment-3315062960
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binding us to log messages as opposed to effects reduces the robustness of the test. I don't understand why we'd want that.
