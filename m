From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 09:05:54 +0000
Message-ID: <572065.rc4302147471@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232310304@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232310304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4302147471
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -## Reference {#foo-reference}
> -
> -### `buildFooPackage` {#foo-buildFooPackage}
> -
> -Builds a Foo application from source.
> -
> -#### Inputs {#foo-buildFooPackage-inputs}
> +The Nixpkgs manual follows a set of conventions.

I think it is best to narrow the scope of this file to Nixpkgs (_for now_?) 

At the moment, there are two style guides (this, and in Nix.dev) – and it not even accurate to say the manuals follow them. I would propose that we first merge the two style guides, and progressively clarify its role, and the distinction between _guide_ and _reference_, etc.
