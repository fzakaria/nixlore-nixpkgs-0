From: "lgehr" <lgehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Sat, 20 Dec 2025 19:23:34 +0000
Message-ID: <463989.c3678051960@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3678051960
X-GitHub-Login: lgehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to make it work with the help of https://discourse.nixos.org/t/sunshine-self-hosted-game-stream/25608/32 

However `escapeSystemdExecArgs` still seems to be a bug. Should I make a PR?
Also maybe we could add the hack from the forum as an option to the module? running steam is probably a common use-case
