From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --elevate run0 --ask-elevate-password --target-host fails with "Access denied" when FIDO2 is enabled for polkit-1 PAM service
Date: Sun, 12 Jul 2026 09:46:38 +0000
Message-ID: <540098.c4950732772@nixpkgs.nixlore.dev>
In-Reply-To: <540098@nixpkgs.nixlore.dev>
References: <540098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540098#issuecomment-4950732772
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's handle this in the upstream issue.

I think this is a config issue rather than a bug in the agent, using `interactive` in your pam config is not really compatible with how this agent works.
