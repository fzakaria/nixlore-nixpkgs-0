From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zorite: init at 0.13.0
Date: Fri, 06 Nov 2026 21:42:11 +0000
Message-ID: <539400.c6696449799@nixpkgs.nixlore.dev>
In-Reply-To: <539400@nixpkgs.nixlore.dev>
References: <539400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539400#issuecomment-6696449799
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS unstable with an AMD GPU (RX 7900 GRE).

It's worth noting that Zed itself (which runs fine on my machine) has more dependencies: https://github.com/NixOS/nixpkgs/blob/9b01e90e05c4af894c1043d98bff2188be9a225f/pkgs/by-name/ze/zed-editor/package.nix#L163 I assume there is one or more missing from this package
