From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 17:59:12 +0000
Message-ID: <508301.c4216366692@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4216366692
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing it out!
That makes me question if we need it for smartmon, but thats maybe for some other time!
I am drafting a potential PR to make configuring GPU configs a bit easier using the `GPU_COLLECTOR` variable.
But I must say, the module is becoming more and more complicated 😂
