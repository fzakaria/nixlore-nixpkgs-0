From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: replace os.system with subprocess.run
Date: Mon, 13 Jul 2026 10:50:24 +0000
Message-ID: <541270.rc3570011065@nixpkgs.nixlore.dev>
In-Reply-To: <541270.patch.4abe0c81a77a@nixpkgs.nixlore.dev>
References: <541270@nixpkgs.nixlore.dev> <541270.patch.4abe0c81a77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541270#discussion_r3570011065
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

Please use a list instead of a string (removing the `+ " " +`) for this and set shell to False.
