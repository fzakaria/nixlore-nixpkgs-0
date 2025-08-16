From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 12:35:40 +0000
Message-ID: <434081.c3193643958@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193643958
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `nix-update-script` work for `fetchgit`? Can't remember, but if so, you should prob add:
> 
> ```nix
>   passthru.updateScript = nix-update-script { };
> ```

No, I don't think `nix-update` supports radicle yet. In theory you could write a custom update script, but, as I mentioned above, you would also need to update the node id if the tag is published by a different delegate.
