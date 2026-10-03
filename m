From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/styleguide: separate quoted examples to render as multiple lines
Date: Sat, 03 Oct 2026 13:00:35 +0000
Message-ID: <567393.r5400852362@nixpkgs.nixlore.dev>
In-Reply-To: <567393@nixpkgs.nixlore.dev>
References: <567393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567393#pullrequestreview-5400852362
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How about:

``` 
> Getting Started
>
> Overview
>
> Configure The Database
``` 

https://github.com/DavidAnson/markdownlint/blob/v0.41.1/doc/md028.md

> Rationale: Some Markdown parsers will treat two blockquotes separated by one or more blank lines as the same blockquote, while others will treat them as separate blockquotes.

Also noticed that there are some typos in the commit message.
