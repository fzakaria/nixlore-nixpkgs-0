From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Mon, 24 Nov 2025 12:14:35 +0000
Message-ID: <460309.c3570502684@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3570502684
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure! Would it be useful to get to the bottom of this? I'm happy to roll back and dive in

If you could, that would be, great thank you. We'd be able to provide more precise information on the breaking change. My main hunch would be using `lib.mkBefore` on your list of `LoadCredential` files and whether it unbreaks it (we could then advise it as a migration step).

> Maybe it was because the failure was after the genJqSecretsReplacement changes were merged but before this PR was merged

`genJqSecretsReplacement` was left (virtually) untouched, so that is unlikely.
