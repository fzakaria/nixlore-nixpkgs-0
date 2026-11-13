From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: add updateScript
Date: Fri, 13 Nov 2026 02:09:19 +0000
Message-ID: <450105.c6841712545@nixpkgs.nixlore.dev>
In-Reply-To: <450105@nixpkgs.nixlore.dev>
References: <450105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450105#issuecomment-6841712545
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt at rebasing it. As far as I could tell the only thing that needed to be updated was the path to the nix file in the ghidra-bin case where it needs to be a bit more manual. It still *seems* to work. If this does get merged hopefully it can help reduce more toil in the future than it has already caused.
