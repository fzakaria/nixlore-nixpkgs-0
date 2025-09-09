From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ansible_2_17
Date: Tue, 09 Sep 2025 08:35:26 +0000
Message-ID: <441244.c3269532662@nixpkgs.nixlore.dev>
In-Reply-To: <441244@nixpkgs.nixlore.dev>
References: <441244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441244#issuecomment-3269532662
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for dropping by!
Indeed, the handy package ansible_2_17 allows me to be consistent with my workplace's ansible version.
I used to drop into a nix shell every time I needed to do ansible stuff, as one does, but when trying to do so after updating my system (I use flakes, so `nix flake update && nixos-rebuild ...`), I got the aforementioned build failure.
Were you able to, say, successfully run `nix-shell -p ansible_2_17` ?
