From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 17:13:00 +0000
Message-ID: <588955.c7224158096@nixpkgs.nixlore.dev>
In-Reply-To: <588955@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#issuecomment-7224158096
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've built and run this in a VM. A few requested fixes below.
> 
> I think it's worth making much more explicit that this _isn't_ the application, just an installer for the application that then gets downloaded and installed into `~/CommLink6`. That's not a problem, per se, but it is _really_ unusual as a packaging mechanism in Nixpkgs. At the least, I'd rename the attribute to `commlink6-installer` or similar.
> 
> The naming also isn't quite right: this is version 1.0.3 of the installer for (currently) version 1.15.0 of an application called (in various places) Commlink, Commlink6 or CommLink6. I'd drop the `_` from the attribute name and the `-` from the package name.
> 
> In any case, I'm not at all convinced this is a good package to include in Nixpkgs per https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package. In particular, it doesn't seem likely to me that this will have many users at all from the Nixpkgs community.

Oh, man. This comment just leaves me stunned. I became a maintainer because I was looking for packages for my NixOS setup and couldn't find them—so I added them myself. I understand that this might not be the most "business-minded" approach. On the other hand, Nixpkgs is, above all, one thing: a repository built by the community, for the community. Most people here do this in their spare time—much like the vast majority of people involved with Linux on the desktop. NixOS is a hobby. If I had to stop and consider whether every package I want to maintain would appeal to a broad target audience, I’d probably have to quit—because, honestly, I have no idea. But that’s not the point. The point is that not everyone has the time or the patience to do this kind of work. Nix—especially because it’s based on a functional programming language—is incredibly difficult to grasp. I know so many people who have zero interest in functional programming languages, nor any desire for their operating system to be defined by one. Nix is ​​a niche. NixOS is a niche within a niche, and it’s driven by people who dedicate their own free time to it. Personally, I like to use my free time for things I wouldn't otherwise get to do—like building *Shadowrun 6* characters, for example.

As for the "updater" issue: the updater and the program aren't separate entities. You can't install the program on its own; even the documentation doesn't refer to an "updater" as a distinct component. *Commlink6* and its updater are one and the same.

Honestly, it doesn't matter to me whether you think this package is great. *I* think it’s great—and when I maintain packages, that’s what matters to me. If you close the pr, I'll just reopen it. 

*Thats* The Deal.
