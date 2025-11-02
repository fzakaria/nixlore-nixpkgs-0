From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rebild upgrade
Date: Sun, 02 Nov 2025 16:35:03 +0000
Message-ID: <457730.c3478090367@nixpkgs.nixlore.dev>
In-Reply-To: <457730@nixpkgs.nixlore.dev>
References: <457730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457730#issuecomment-3478090367
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did you remove support for kernel 6.16 and, accordingly, zfs-kernel-2.3.4 from 25.05?

It says so on the tin:
> `linux 6.16 was removed because it reached its end of life upstream`.

Please use the LTS kernel with ZFS, as that is the main kernel supported by upstream ZFS.
