From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Thu, 09 Jul 2026 18:50:48 +0000
Message-ID: <539623.c4928479473@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4928479473
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build sandbox does not use KVM. The nixos test container currently claims to require KVM, but does not.

The former always works and is not related to your KVM issue. My worry is that either you have built this without the sandbox or not at all.
