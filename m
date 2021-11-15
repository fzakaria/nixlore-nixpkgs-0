From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 15 Nov 2021 16:58:30 +0000
Message-ID: <142204.c969112113@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-969112113
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't mind carrying that alias indefinitely. Checking the git blame of the aliases.nix file, It looks like the majority of aliases are several years old. It seems to be normal for aliases to stay for a long time or even forever.

I think most people agree, that the nix community has a big usability problem which is holding adoption back.
Inconsistent and weird naming of stuff contributes to that and therefore I think fixing it is important.

The name `fetchzip` is particularly bad, as the first impression gives me a very clear idea about what it does, so I wouldn't even consider reading the manual, which keeps me from learning that the first impression is just plain wrong.
Wrong names are worse than weird names.
