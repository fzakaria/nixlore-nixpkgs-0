From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Tue, 23 Dec 2025 05:44:46 +0000
Message-ID: <473479.c3685196680@nixpkgs.nixlore.dev>
In-Reply-To: <473479@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#issuecomment-3685196680
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the nixos tests working, when I test this on my own machine slurmrestd fails because it wasn't compiled with s2n support. I'll update the Slurm package.nix file to include that tomorrow.
