From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Thu, 25 Sep 2025 10:35:50 +0000
Message-ID: <443714.c3333333163@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3333333163
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok got it @SuperSandro2000 . If am saying something that doesn't make sense feel free to correct me, because I am a newbie on Nix.

From what I understand the package was broken because it was missing some mandatory [runtime dependencies](https://podman.io/docs/installation#building-from-source) (you can see that on the list it contains iptables and netavark). Podman as package should include all its mandatory dependencies, so it can run properly without requiring users to manually add them as `extraPackages`.
