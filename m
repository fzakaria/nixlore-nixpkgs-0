From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 15:27:27 +0000
Message-ID: <517324.rc3267516245@nixpkgs.nixlore.dev>
In-Reply-To: <517324.rc3263405874@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.rc3263405874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3267516245
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix

> just evaluate `pkgs.nixos {}` (empty set for all-defaults) in your clone of Nixpkgs before and after touching `programs.sqlite`. as you can see, it works in the example above

Oh cool, took me a bit to wrap my head around it but it makes sense and is a useful trick to know. Thanks!

> not a blocker, but a useful lesson nonetheless. your local `master` is there only for pulling from `origin/master`

heard

> unrelated, a compsci degree is hell of an overkill for a simple change like yours

maybe, but it feels like there are a lot of "cultural norms" that are promoted by compsci degree / software dev company experience. I'm just trying to signal that I have no idea what these norms are and apologize if I step over some lines because of it. Honestly the github PR process is somewhat confusing to me still. Appreciate you though!
