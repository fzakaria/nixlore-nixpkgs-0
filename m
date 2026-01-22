From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bytestring-nums: nix bundle fails: bytestring-nums is broken (GHC 9.x ambiguity error)
Date: Thu, 22 Jan 2026 10:18:48 +0000
Message-ID: <477128.c3783609051@nixpkgs.nixlore.dev>
In-Reply-To: <477128@nixpkgs.nixlore.dev>
References: <477128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477128#issuecomment-3783609051
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a patch and manually applied it, it seems to work by modifying the automatically-generated file... but there is no mechanism I think to apply patches to that file from the outside.
