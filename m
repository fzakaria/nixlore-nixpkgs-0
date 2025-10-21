From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:49:27 +0000
Message-ID: <450864.rc2449201054@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.6d89dcd57701@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.6d89dcd57701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449201054
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -0,0 +1,1250 @@
> [...]
> +      "hehongbo": 665472
> +    },
> +    "members": {
> +      "CertainLach": 6235312,
> +      "SigmaSquadron": 174749595,
> +      "digitalrane": 1829286,
> +      "hehongbo": 665472
> +    },

Commenting in a random place: Should we save space by not duplicating maintainers into members? We can just put these together when reading the file.

Not sure whether it's worth it, though. I do think that fewer lines in the file would make for better diffs, though.
