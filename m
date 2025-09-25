From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(podman): add mandatory runtime dependencies
Date: Thu, 25 Sep 2025 10:34:32 +0000
Message-ID: <444116.c3333328634@nixpkgs.nixlore.dev>
In-Reply-To: <444116@nixpkgs.nixlore.dev>
References: <444116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444116#issuecomment-3333328634
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok got it @SuperSandro2000 . If am saying something that doesn't make sense feel free to correct me, because I am a newbie on Nix.

From what I understand the package was broken because it was missing some mandatory [runtime dependencies](https://podman.io/docs/installation#building-from-source) (you can see that on the list it contains iptables and netavark). Podman as package should include all its mandatory dependencies, so it can run properly without requiring users to manually add them as `extraPackages`.
