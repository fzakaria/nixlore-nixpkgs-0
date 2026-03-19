From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.104.6 -> 1.104.10
Date: Thu, 19 Mar 2026 11:48:57 +0000
Message-ID: <501149.c4089578676@nixpkgs.nixlore.dev>
In-Reply-To: <501149@nixpkgs.nixlore.dev>
References: <501149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501149#issuecomment-4089578676
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, you can just use `nix-shell ./maintainers/scripts/update.nix --argstr package "raycast" --argstr commit true --argstr skip-prompt true`

You'll get exact same commit as you made Claude do:

https://github.com/user-attachments/assets/8888b333-0788-41fe-9d78-3585055fe532

From what I see https://github.com/NixOS/nixpkgs/commits/master/?author=Claude Claude has never been `Co-Authored-By` before.

So you might have to remove Claude from `Co-Authored-By`, not sure if Claude (or any other AI) is allowed to contribute on nixpkgs?
