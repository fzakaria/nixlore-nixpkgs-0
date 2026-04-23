From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0-unstable-595.58.03
Date: Thu, 23 Apr 2026 23:56:16 +0000
Message-ID: <498407.c4309262283@nixpkgs.nixlore.dev>
In-Reply-To: <498407@nixpkgs.nixlore.dev>
References: <498407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498407#issuecomment-4309262283
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 this is decidely _not_ nvibrant `v1.2.0`.

though this package depends on `v1.2.0` as a source, it is actually being built using the latest **unstable** open-gpu-kernel-modules to remain as up to date as possible, and the versioning should reflect that. 

please do not change the title of the PR based on your suggested changes alone.

EDIT: i've updated the PR description to be clearer as to why the version changed.
