From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 04:22:59 +0000
Message-ID: <448617.c3368737123@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368737123
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. 

To revert a commit on Nixpkgs, I usually do this (you need to be using flakes for this).

1. Fork Nixpkgs if you haven't already
2. You can just checkout Nixpkgs `nixos-unstable` into a new branch
3. Revert that commit using git revert 5dca5c28b4cd6ad678b4ed7f81a69d9011393e1a
4. Push the commit to your Nixpkgs fork 
5. Point Nixpkgs input of your configuration flake to your modified Nixpkgs branch.
