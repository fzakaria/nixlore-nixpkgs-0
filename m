From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Sat, 14 Nov 2026 19:18:58 +0000
Message-ID: <581960.c6882882576@nixpkgs.nixlore.dev>
In-Reply-To: <581960@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#issuecomment-6882882576
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't use `mkKdeDerivation`, it should not be in `kdePackages`, or `pkgs/kde`. Please move to by-name.
