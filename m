From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Thu, 23 Oct 2025 21:25:06 +0000
Message-ID: <451675.c3439270109@nixpkgs.nixlore.dev>
In-Reply-To: <451675@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#issuecomment-3439270109
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you seen [vicinaehq/vicinae#245](https://github.com/vicinaehq/vicinae/pull/245) by @bendi-github? This PR here seems to be derived from what is available upstream in `nix/vicinae.nix`, but that PR offers some major simplifications to the derivations. It's out of date, but I've adapted them to the latest version, and it _seems_ to build and run completely fine on my system (x86_64-linux). It might be worth adapting some of the simplifications here and seeing if they help? I've included a possible version below.
> Adapted version of vicinae#245
> 
> (As a minor nicety, this also happens to build significantly faster (6m55s vs 17m34s on my machine) for reasons entirely unknown to me.)

i agree that we should take this chance to clean up the build.
