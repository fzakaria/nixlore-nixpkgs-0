From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine,refind,systemd-boot: fail to install from live USB when configuration uses Lix
Date: Thu, 05 Nov 2026 18:21:00 +0000
Message-ID: <583148.c6665763412@nixpkgs.nixlore.dev>
In-Reply-To: <583148@nixpkgs.nixlore.dev>
References: <583148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583148#issuecomment-6665763412
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing the nix-env invocation with reading `/nix/var/nix/profiles/` would fix the issue, unless there are problems with that (I'm not aware of any, please inform me, if there are any).
