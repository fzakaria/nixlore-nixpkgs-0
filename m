From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rv: init at 0.23.1
Date: Thu, 15 Oct 2026 20:44:00 +0000
Message-ID: <573525.c6201889252@nixpkgs.nixlore.dev>
In-Reply-To: <573525@nixpkgs.nixlore.dev>
References: <573525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573525#issuecomment-6201889252
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @BerriJ That is the conclusion I've come to as well. My team uses this hybrid approach. You can see our template devshell here if you are interested. It does come with many system libraries and various environment variables that make nix + rv + positron (among other tools) "just work" for our analysts

May I ask: if you go to great length to install all the sysdeps with nix, why don't you go one step further, and define the rPackages as well? Actually, you don't need all this libssl and libxml and other stuff, because they are already defined in the rPackages tree. so you'd get it for free, completely eliminating the need for rv uvr and other managers as well.

But there are other use cases where having rv packaged could be useful. So I'll check the PR as well if I have time before it gets merged :)
