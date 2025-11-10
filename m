From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Mon, 10 Nov 2025 21:01:34 +0000
Message-ID: <460445.c3513879414@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3513879414
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the additional information and the PR.

As NUT on Nix is primarily run as a systemd service, the user and group is set accordingly, it is however as you also pointed out the generation of the udev rules that is more of an issue. :)
> Generated `udev.rules` and similar files may be in more trouble to get adjusted for a custom deployment.
