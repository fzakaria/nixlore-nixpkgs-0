From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:55:48 +0000
Message-ID: <428862.c3124507692@nixpkgs.nixlore.dev>
In-Reply-To: <428862@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#issuecomment-3124507692
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't want to manually wrap it, you can use the `buildPythonApplication` API for projects that don't use proper Python packaging. Just setup `format` to `other`, and have an `installPhase` that moves the script file to the bin directory. Here's an example:
bc92f8a3492a920680fd8896dce4a0602e410af6
