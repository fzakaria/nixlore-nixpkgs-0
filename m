From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_4_0: init at 4.0.0
Date: Sat, 18 Apr 2026 06:19:08 +0000
Message-ID: <509987.c4273001415@nixpkgs.nixlore.dev>
In-Reply-To: <509987@nixpkgs.nixlore.dev>
References: <509987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509987#issuecomment-4273001415
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to but we'd upset CI because it insists on adding strictDeps and __structuredAttrs for new packages.  We could either disregard it or consider some extraDrvAttrs to enable only for openssl_4_0.
