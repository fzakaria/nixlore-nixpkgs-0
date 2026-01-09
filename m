From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Fri, 09 Jan 2026 19:50:05 +0000
Message-ID: <477410.c3730356606@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#issuecomment-3730356606
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we have two options:
> 
> 1. Break `k3s_1_31`
> 2. Not backport updates for all other packages
> 
> I prefer option 1 and don't even feel bad about breaking an EOL package. Users that really need an up-to-date stable nixpkgs revision and `k3s_1_31` (I doubt there are many) can use an overlay to make it work.

I'm very much inclined to agree, though breaking an existing package on stable still feels a bit wrong... either way a third opinion is definitely needed before merging this, cc @NixOS/k3s
