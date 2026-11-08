From: "paolobarbolini" <paolobarbolini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-workspace: fix unsandboxed build on Ubuntu hosts
Date: Sun, 08 Nov 2026 13:42:48 +0000
Message-ID: <584932.c6722234806@nixpkgs.nixlore.dev>
In-Reply-To: <584932@nixpkgs.nixlore.dev>
References: <584932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584932#issuecomment-6722234806
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't think it's reasonable to attempt to patch out every possible impurity that the sandbox is explicitly there to prevent, just in case someone is running without it for some reason.

Ok makes sense.  I've updated the CI config to allow nix to use the sandbox, which was broken before, and now it works as expected. Thanks.
