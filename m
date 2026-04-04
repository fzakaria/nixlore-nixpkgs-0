From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix stop behavior
Date: Sat, 04 Apr 2026 00:51:17 +0000
Message-ID: <505784.r4057807954@nixpkgs.nixlore.dev>
In-Reply-To: <505784@nixpkgs.nixlore.dev>
References: <505784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505784#pullrequestreview-4057807954
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm these changes make unifi stop work as expected and no longer leave a `mongod` process to be `kill`ed by systemd after the 5m timeout.
