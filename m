From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/aria2: Allow openPorts to be used even when service disabled
Date: Mon, 08 Jun 2026 16:47:06 +0000
Message-ID: <439746.c4651280780@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746#issuecomment-4651280780
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree. For ad-hoc firewall configuration there is `nixos-firewall-tool`, anything permanent should find its way into nix config files. But there I would suggest using the snippet that I posted if you only want to open the ports since that doesn't have to do anything with aria2 per se, there are other bittorrent clients that use the same port range.
