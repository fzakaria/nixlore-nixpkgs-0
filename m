From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 17:10:47 +0000
Message-ID: <481463.c3774016090@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3774016090
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah my bad. So it's working in prismlauncher already with its FHS env and it's not working when you run it directly because you aren't in one.

You could set up a FHS env definition in a devShell or shell.nix with the required libraries. You could also try using `steam-run` from nixpkgs to launch the server, it's already set up and has ≈the kitchen sink in an FHS env. Just prefix the invocation with steam-run like `steam-run java ...`
