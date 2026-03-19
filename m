From: "x-delfino" <x-delfino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty-bin: fails to launch on aarch64-darwin with code signature invalid since 1.3.0
Date: Thu, 19 Mar 2026 13:51:46 +0000
Message-ID: <501200.c4090286559@nixpkgs.nixlore.dev>
In-Reply-To: <501200@nixpkgs.nixlore.dev>
References: <501200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501200#issuecomment-4090286559
X-GitHub-Login: x-delfino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additional context
> 
> A previous ghostty-bin version worked correctly on the same machine before upgrading.
> Reinstalling the package did not resolve the issue.

@tolkonepiu  when you say reinstall, did you remove the package then re-add it, rather than just reapplying the same config? the reason I ask that doing remove from nix config -> rebuild -> add to nix config -> rebuild consistently fixes the issue for me
