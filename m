From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Thu, 26 Nov 2026 09:50:40 +0000
Message-ID: <498195.c7188550559@nixpkgs.nixlore.dev>
In-Reply-To: <498195@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#issuecomment-7188550559
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you tried with this PR enabled, right? If so, try adding:

    hardware.facter.detected.graphics.nvidia.enabled = false;
