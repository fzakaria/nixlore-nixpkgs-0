From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernel config
Date: Sun, 11 Oct 2026 22:49:14 +0000
Message-ID: <572634.c6114773645@nixpkgs.nixlore.dev>
In-Reply-To: <572634@nixpkgs.nixlore.dev>
References: <572634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572634#issuecomment-6114773645
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'll change this to exempt all files in `pkgs/os-specific/linux/kernel/*` so it covers the config and package.~~

Reconsidered this, kernel changes are usually just the config so for now I won't add a more complicated exemption.
