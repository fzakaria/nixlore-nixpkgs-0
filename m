From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleport: tsh hardcodes nix store path in kube config
Date: Thu, 27 Nov 2025 21:06:27 +0000
Message-ID: <465569.c3587272310@nixpkgs.nixlore.dev>
In-Reply-To: <465569@nixpkgs.nixlore.dev>
References: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569#issuecomment-3587272310
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, teleport upstream install itself in `/opt/teleport/` or something like this on all distros. That's probably why they pin it to a fixed location.
I guess, using the version from `PATH` is fine, as there should only be one version present at a time.

Maybe you can PR your patch, so we can have a look if it makes sense.
