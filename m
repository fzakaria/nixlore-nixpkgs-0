From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 14:03:16 +0000
Message-ID: <498887.c4206830944@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4206830944
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, without https://github.com/NixOS/nixpkgs/pull/507588 your atuin daemon will not get restarted when you switch to a generation with a different version. And atuin does not support mixing versions between client and daemon.
