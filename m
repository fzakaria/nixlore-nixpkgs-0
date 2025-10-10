From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Fri, 10 Oct 2025 12:20:34 +0000
Message-ID: <450617.c3389794875@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3389794875
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kha20240826 is it possible you're actually on Nixpkgs unstable/master?
Your first comment says you're on Nixpkgs Stable, which has [awscli2 pinned to 2.27.2](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/aw/awscli2/package.nix#L67), but your logs show `awscli2-2.30.6`.

I'm seeing this same excruciating build on the tip of unstable.
