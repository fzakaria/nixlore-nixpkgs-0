From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 28 Mar 2026 17:48:37 +0000
Message-ID: <493089.rc3005103426@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3000651186@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3000651186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3005103426
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix

After rereading the manual I've realised that I was probably wrong and all of these except `setuptools` should go into `nativeBuildInputs` because they are not in `build-system.requires/setup_requires`, so I've moved them. I don't understand the actual build-time implications of putting stuff into `build-system` versus `nativeBuildInputs` though
