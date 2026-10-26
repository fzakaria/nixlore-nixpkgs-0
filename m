From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 4.14.1 -> 4.14.2
Date: Mon, 26 Oct 2026 13:29:03 +0000
Message-ID: <576177.c6417202554@nixpkgs.nixlore.dev>
In-Reply-To: <576177@nixpkgs.nixlore.dev>
References: <576177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576177#issuecomment-6417202554
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this removes support for aarch64-darwin because of `error: Refusing to evaluate package 'elfutils-0.195' in /nix/store/j55kmjndg118z812pv608a1i33j494h5-source/pkgs/by-name/el/elfutils/package.nix:153 because it is not available on the requested hostPlatform`
