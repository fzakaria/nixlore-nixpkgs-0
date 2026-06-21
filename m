From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: add `shouldCheck` escape hatch to mkPackage
Date: Sun, 21 Jun 2026 22:24:54 +0000
Message-ID: <534016.r4540354490@nixpkgs.nixlore.dev>
In-Reply-To: <534016@nixpkgs.nixlore.dev>
References: <534016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534016#pullrequestreview-4540354490
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this is preferable over explicit `doCheck` overrides with overlaying since we support overlaying. Or if this is a target nixpkgs is supporting, just add the right checks to disable things.
