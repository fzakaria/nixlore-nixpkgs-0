From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.0.10 -> 0.1.2
Date: Sun, 19 Oct 2025 15:05:06 +0000
Message-ID: <453548.c3419734514@nixpkgs.nixlore.dev>
In-Reply-To: <453548@nixpkgs.nixlore.dev>
References: <453548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453548#issuecomment-3419734514
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In darwin, there is no problem in 0.0.10:

Starting with 0.1.x the project depends on ```mac-notification-sys```, and in the Nix sandbox this fails to compile on Darwin due to clang’s module cache path (/homeless-shelter/.cache/clang/ModuleCache/...). I’ve restricted the package to platforms.linux for now.
