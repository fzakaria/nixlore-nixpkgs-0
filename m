From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11.persistenced: fix build
Date: Thu, 04 Sep 2025 07:34:00 +0000
Message-ID: <439514.c3252313742@nixpkgs.nixlore.dev>
In-Reply-To: <439514@nixpkgs.nixlore.dev>
References: <439514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439514#issuecomment-3252313742
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why nixpkgs-review doesn't pick the package up.

here it is, on x86_64-linux

```console
$ nix build -f . linuxPackages.nvidia_x11.persistenced --arg config '{allowUnfree = true;}' --print-out-paths --no-link
/nix/store/5v613w924d60bxxq8jhmsqqqhljkwzx7-nvidia-persistenced-570.181
```
