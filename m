From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lulu: 4.3.1 -> 4.5.1 and added metadata
Date: Sun, 09 Aug 2026 02:12:23 +0000
Message-ID: <550158.c5229315318@nixpkgs.nixlore.dev>
In-Reply-To: <550158@nixpkgs.nixlore.dev>
References: <550158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550158#issuecomment-5229315318
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> lulu.meta.identifiers.purl
> "pkg:generic/objective-see/LuLu@4.5.1?download_url=https://github.com/objective-see/LuLu/releases/download/v4.5.1/LuLu_4.5.1.dmg"
> 
> nix-repl> :p lulu.meta.identifiers.possibleCPEs
> [
>   {
>     cpe = "cpe:2.3:a:objective-see:lulu:4.5.1:*:*:*:*:macos:*:*";
>     cpeParts = {
>       edition = "*";
>       language = "*";
>       other = "*";
>       part = "a";
>       product = "lulu";
>       sw_edition = "*";
>       target_hw = "*";
>       target_sw = "macos";
>       update = "*";
>       vendor = "objective-see";
>       version = "4.5.1";
>     };
>   }
> ]
> ```

I actually made a mistake there, even tho the name and product are case-insensitive, the purl and mitre spec explicitly say to use lower case. Fixed!
