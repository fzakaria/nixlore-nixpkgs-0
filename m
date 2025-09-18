From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 20:08:05 +0000
Message-ID: <444038.c3309494051@nixpkgs.nixlore.dev>
In-Reply-To: <444038@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#issuecomment-3309494051
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Is there anything I need to do now on my end? Also is the proccess the same if I need to update the package?

A nixpkgs commiter needs so come around. You might want to wait few days and if there is no reaction you could post it at https://discourse.nixos.org/t/prs-already-reviewed/2617/2493  (but please really wait a few days to give people actually pick it up on their own).

the approval labels help a lot when being set and ofc a person having the pr approved (so that the approval label is true :slightly_smiling_face: ).


For updating:
Yeah you want then to create an update PR that updates the version, hasn and npmDepsHash. 
If you provide an `passthru.updateScript` you could also use the maintainer script to create the diff (less manual work for you as maintainer).  

@r-ryantm might also pick it up on its own (its a [bot](https://nix-community.github.io/nixpkgs-update/r-ryantm/#r-ryantm) that creates version bump prs), if its detecting that there is a new version available.

Other interesting docs might be:
https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#tools-for-maintainers
https://github.com/NixOS/nixpkgs/blob/2540a562466ef28546d62111f4657a5fc3af2a67/pkgs/README.md#automatic-package-updates


Edit: As i dont have any clue how to test that package properly i will not leave an approval, tho the comment i was raising is addressed fully.
