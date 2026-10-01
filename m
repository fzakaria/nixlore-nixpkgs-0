From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 11:42:29 +0000
Message-ID: <567803.rc4154969071@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4154864035@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4154864035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4154969071
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,36 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
>  ### Testing redirects
>  
> -Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
> +Once you have a successful build, you can open the aforementioned path in a browser along with the anchor, and observe the redirection.
>  
> -Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload.
> -This is because browsers do not re-run client JS code when only the anchor has changed.
> +To test redirects, perform a browser refresh, as browsers do not re-run client JS code when only the anchor has changed.

I see. This thread really pushed my understanding of Markdown and source formatting in general! Thanks for the valuable inputs.

I agree that the paragraph breaks on your two suggestions are unnecessary; I'll hopefully come to that soon! 🙌
