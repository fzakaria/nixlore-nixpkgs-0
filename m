From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Mon, 29 Sep 2025 14:07:06 +0000
Message-ID: <447043.c3347182045@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3347182045
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good to me, but is it possible either to add some documentation somewhere for anyone who wants to use this or directly in this PR to add the plugin option, which would "be the documentation"?

On my side, Podman and Files seem to works perfectly ! 
However, the virtual machine does not show up. Maybe I just miss some KVM stuff; I'll look after that.
How I added it to my conf : https://forge.onyx.ovh/eymeric/flake/commit/b13392aa77ae2214aded7362e177068a20f902c7
