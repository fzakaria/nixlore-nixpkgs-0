From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 14:28:07 +0000
Message-ID: <500936.c4082981441@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4082981441
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the password prompt is not working correctly on your system (pkexec). If you want prompt-less recording then you need to enable gpu-screen-recorder as mentioned here: https://wiki.nixos.org/wiki/Gpu-screen-recorder that should make it work for you.
