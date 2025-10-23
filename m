From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.aotriton is failing on hydra due to ENOSPC
Date: Thu, 23 Oct 2025 14:13:36 +0000
Message-ID: <453992.c3437261433@nixpkgs.nixlore.dev>
In-Reply-To: <453992@nixpkgs.nixlore.dev>
References: <453992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453992#issuecomment-3437261433
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like aotriton succeeded yesterday, so its space usage isn't so bad that it always fails.

https://hydra.nixos.org/build/310732881

Leaving this open because it still needs looked into and hopefully improved.
