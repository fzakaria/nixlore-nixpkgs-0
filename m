From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.184
Date: Fri, 24 Apr 2026 17:42:46 +0000
Message-ID: <511317.rc3139389961@nixpkgs.nixlore.dev>
In-Reply-To: <511317.rc3128023323@nixpkgs.nixlore.dev>
References: <511317@nixpkgs.nixlore.dev> <511317.rc3128023323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511317#discussion_r3139389961
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix

Done — added `writableTmpDirAsHomeHook` to `nativeBuildInputs` and dropped the three inline `export HOME=$(mktemp -d)` lines. Thanks!
