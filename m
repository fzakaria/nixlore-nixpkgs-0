From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Mon, 24 Nov 2025 10:56:55 +0000
Message-ID: <460309.c3570142960@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3570142960
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My point is, your file would still be mounted by the LoadCredential script, using the path you set up.
> 
> Could it be an ordering issue in the list or `LoadCredential` files?

not sure! Would it be useful to get to the bottom of this? I'm happy to roll back and dive in

Maybe it was because the failure was after the `genJqSecretsReplacement` changes were merged but before this PR was merged?
