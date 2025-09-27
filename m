From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 19:25:59 +0000
Message-ID: <431820.c3341993344@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3341993344
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `C:\Program Files\MyApp` hierarchy is used in a manner akin to the nix store prefixes. For apps that are cross compiled or cross platform it is not uncommon to open a directory like that and find the familiar bin, lib, and even etc or share directories inside of it. It seems odd to recreate the whole structure from the root up, doesn't it?  The whole discussion hinges on the placement of files below that level.
