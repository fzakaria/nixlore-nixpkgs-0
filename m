From: "pwr" <pwr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Sat, 13 Jun 2026 10:39:47 +0000
Message-ID: <531298.c4698277680@nixpkgs.nixlore.dev>
In-Reply-To: <531298@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4698277680
X-GitHub-Login: pwr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a ST setting, `"disable_plugin_host_3.3": true` which stops the `plugin_host-3.3` process from starting.
If that is set as a default preference, the `plugin_host-3.3` binary could even be removed from the final package.
