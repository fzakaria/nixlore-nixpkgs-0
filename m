From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Sat, 20 Jun 2026 16:15:36 +0000
Message-ID: <516412.rc3446945395@nixpkgs.nixlore.dev>
In-Reply-To: <516412.rc3446943493@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.rc3446943493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3446945395
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix

I would suggest using `install` helper instead of mkdir + cp combo.
