From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 12 Mar 2026 00:30:53 +0000
Message-ID: <478109.c4043087742@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4043087742
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Containers cannot run setuid wrappers.

@kmein, could you rephrase this to make it clear that the limitation here is not with containers, it's a constraint of the nix build sandbox? We have already got the systemd-nspawn profile that people could use to run containers outside of the build sandbox, and setuid works fine in those.
