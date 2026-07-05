From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Sun, 05 Jul 2026 16:13:21 +0000
Message-ID: <538006.c4886693596@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4886693596
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my nix flake for the latest mesa version and both ghostty and lem are now working. Not sure what happened there. The `vulkaninfo`, `eglinfo` and `strace` errors are still there but I'm not gonna look a gift horse in the mouth. I'll keep the issue open and I'll be willing to perform any testing the maintainers would like to see. If not, I'm okay with closing the issue as well
