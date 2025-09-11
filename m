From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-policy-agent on aarch64-linux
Date: Thu, 11 Sep 2025 10:01:22 +0000
Message-ID: <442001.c3279656523@nixpkgs.nixlore.dev>
In-Reply-To: <442001@nixpkgs.nixlore.dev>
References: <442001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442001#issuecomment-3279656523
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My unterlying issue is that matrix-authentication-service isn't cached on unstable, as hydra didn't build it as the opa failure is cached from the staging-next branch.
A manuell retrigger of the hydra job for opa should maybe fix it?

https://hydra.nixos.org/build/306935112
