From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Thu, 08 Oct 2026 13:33:42 +0000
Message-ID: <549682.c6061031390@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#issuecomment-6061031390
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not the happiest that I had to patch the upstream gradle lockfile to increment the minor version of jacoco, but I could not figure out why `gradle.fetchDeps` was pulling down a newer version, hopefully the patch can be removed on the next version bump.

This PR is running fine on my local existing Grimmory.

I should probably squash down the commits into two clean package and module init commits again.
