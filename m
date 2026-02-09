From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Mon, 09 Feb 2026 16:57:08 +0000
Message-ID: <488750.rc2783599340@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.eebf936faa99@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.eebf936faa99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2783599340
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23255,6 +23060,12 @@
> [...]
>      name = "Roman Volosatovs";
>    };
> +  rwyattwalker = {
> +    email = "wyatt@wwalker.me";
> +    github = "rwyattwalker";
> +    githubId = 82427125;
> +    name = "Wyatt Walker";
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
