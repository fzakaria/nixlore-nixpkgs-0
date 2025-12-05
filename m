From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: fix missing 'password=' config key
Date: Fri, 05 Dec 2025 17:19:12 +0000
Message-ID: <468051.c3617792765@nixpkgs.nixlore.dev>
In-Reply-To: <468051@nixpkgs.nixlore.dev>
References: <468051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468051#issuecomment-3617792765
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The password= prefix was missing for the protocol == nsupdate and secretsFile != null cases. As a result, [...]
> 
> IMHO, this is valuable info and I would like to see stuff like that when reading git log. Please add?

Added to the commit message.
