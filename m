From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/styleguide: separate quoted examples to render as multiple lines
Date: Fri, 02 Oct 2026 07:45:55 +0000
Message-ID: <567393.rc4163798646@nixpkgs.nixlore.dev>
In-Reply-To: <567393.rc4161823906@nixpkgs.nixlore.dev>
References: <567393@nixpkgs.nixlore.dev> <567393.rc4161823906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567393#discussion_r4163798646
X-GitHub-Login: Coca162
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

I went with keeping them as separate blockquotes so that they can be disambiguated from a single example which is multiple lines (currently only seen in the SQLite one I believe). Aesthetically I don't really have a preference either way
