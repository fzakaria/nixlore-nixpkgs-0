From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/styleguide: separate quoted examples to render as multiple lines
Date: Fri, 02 Oct 2026 00:33:01 +0000
Message-ID: <567393.rc4161823906@nixpkgs.nixlore.dev>
In-Reply-To: <567393.patch.50c63e75c32c@nixpkgs.nixlore.dev>
References: <567393@nixpkgs.nixlore.dev> <567393.patch.50c63e75c32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567393#discussion_r4161823906
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -193,13 +193,17 @@ Use sentence case. A reader scanning only headings should understand the page.
>  **Don't:**
>  
>  > Getting Started
> +
>  > Overview
> +
>  > Configure The Database

I agree that these probably shouldn't be rendered as:

> Getting Started Overview Configure The Database

But I'm unsure if it would be best as three separate blockquotes (as proposed in this PR) or as one blockquote with three lines:

```md
> Getting Started \
> Overview \
> Configure The Database
```

> Getting Started \
> Overview \
> Configure The Database
