From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 20 Oct 2026 19:13:53 +0000
Message-ID: <557198.rc4329178144@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4321208867@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4321208867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4329178144
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/update.sh b/pkgs/by-name/pr/proton-drive-cli/update.sh

I just found out that you can even use `extraArgs` inside `nix-update-script`. Maybe this lets us get rid of the entire `update.sh` by evaulating `JS_VERSION` at build time. Still need to test if that works...
