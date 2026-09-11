From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Fri, 11 Sep 2026 15:04:54 +0000
Message-ID: <561555.rc3990487360@nixpkgs.nixlore.dev>
In-Reply-To: <561555.rc3989990282@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev> <561555.rc3989990282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#discussion_r3990487360
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix

I do agree that skipping less tests is better.
Seems like not all can be reenabled though.
In the review-gha this one failed:
"TestServiceUpdateCPUPercent/subsequent_call_calculates_CPU_percentage"
