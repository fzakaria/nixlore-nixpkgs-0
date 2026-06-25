From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 07:59:13 +0000
Message-ID: <535097.c4797093707@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#issuecomment-4797093707
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra
Just a note that the SSH method is more versatile (even though the command to use it might seem more complicated). It can be used in both interactive and non-interactive driver modes the same way (with `enableDebugHook = true`).

I don't have any opinions yet on whether we should deprecate `shell_interact` altogether.
