From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.3.4 -> 0.3.6
Date: Fri, 15 May 2026 16:01:25 +0000
Message-ID: <520289.c4461319089@nixpkgs.nixlore.dev>
In-Reply-To: <520289@nixpkgs.nixlore.dev>
References: <520289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520289#issuecomment-4461319089
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to be caused by resolver v3 which respects rustc-version, the issue has been around for a while, but the error just never popped up in testing since rustc is present on my machine and github actions

i will push an upstream fix that should remove the dependency on rustc in a bit
