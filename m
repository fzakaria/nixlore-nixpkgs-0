From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix shellcheck for bridge reload
Date: Thu, 04 Jun 2026 10:52:42 +0000
Message-ID: <527817.c4621457973@nixpkgs.nixlore.dev>
In-Reply-To: <527817@nixpkgs.nixlore.dev>
References: <527817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527817#issuecomment-4621457973
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, removing backticks is fine. For the other change I would just put a shellcheck directive to ignore it.
