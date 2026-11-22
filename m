From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: "Failed to authenticate with Quick Unlock: Polkit authorisation failed"
Date: Sun, 22 Nov 2026 19:46:30 +0000
Message-ID: <591817.c7084666541@nixpkgs.nixlore.dev>
In-Reply-To: <591817@nixpkgs.nixlore.dev>
References: <591817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591817#issuecomment-7084666541
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding the package to `environment.systemPackages`? Just calling the binary like you're doing in the VM test is not sufficient.
