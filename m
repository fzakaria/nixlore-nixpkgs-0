From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.53.3 -> 3.54.0
Date: Fri, 16 Oct 2026 05:32:38 +0000
Message-ID: <572495.c6208829064@nixpkgs.nixlore.dev>
In-Reply-To: <572495@nixpkgs.nixlore.dev>
References: <572495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572495#issuecomment-6208829064
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, the docs download has a hash mismatch.  Did they update it?
```
error: hash mismatch in fixed-output derivation '/nix/store/bhglanmm5iyjsxdain6y8vzmi3kbcwp4-sqlite-doc-3540000.zip.drv':
         specified: sha256-dnQsv6quvqU1XGtHShjKhQq1EGJfwz+kLQJQ/8rCepU=
            got:    sha256-oXlaxb9JHz57W07OBBDuO04EgPaod7wnzSEnxZH+J74=
```
https://hydra.nixos.org/build/349306542
