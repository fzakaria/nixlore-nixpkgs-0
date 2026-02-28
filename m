From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sphinx-prompt: fails to build on python3.13 (breaks dependent packages like incus)
Date: Sat, 28 Feb 2026 08:58:00 +0000
Message-ID: <494605.c3976702212@nixpkgs.nixlore.dev>
In-Reply-To: <494605@nixpkgs.nixlore.dev>
References: <494605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494605#issuecomment-3976702212
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that my current build issues are fixed by the combination of these two:

- #493406 
- #493404 

These should hit *nixos-unstable* in the next few days.
