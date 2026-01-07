From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Wed, 07 Jan 2026 16:43:32 +0000
Message-ID: <447043.c3719763151@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3719763151
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3508296824

In addition to this, I had to add `${pkgs.gobject-introspection}/lib/girepository-1.0` to `GI_TYPELIB_PATH` in the `postInstall` to avoid another error about not being able to find libxml2.

I have a strong suspicion that is probably not the right way to do that but it does appear to work now, and after adding that I am able to create, view, and install a new VM entirely from the web interface without issue.
