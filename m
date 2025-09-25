From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Thu, 25 Sep 2025 18:17:04 +0000
Message-ID: <445912.c3335343102@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3335343102
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's expected, you need to configure apx to use it.
There's no NixOS apx module, so you'll need to make one yourself.

podman also won't work that way, you need to use the NixOS module. (`virtualisation.podman.enable = true;`)
