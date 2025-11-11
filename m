From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fan2go: 0.10.0 -> 0.11.1
Date: Tue, 11 Nov 2025 18:11:58 +0000
Message-ID: <460051.c3518176799@nixpkgs.nixlore.dev>
In-Reply-To: <460051@nixpkgs.nixlore.dev>
References: <460051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460051#issuecomment-3518176799
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly looked for an authoritative source that dlopen does not work and failed to find a generic one, but
- that's why the `runtimeDependencies` argument of [`autoPatchelfHook`](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook) exists
- on standard distros, the libraries are searched for in /lib and similar paths that simply don't exist on NixOS, so it would be surprising if it worked without specific effort.
