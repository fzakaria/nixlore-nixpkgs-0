From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 14:57:10 +0000
Message-ID: <426309.rc2216276841@nixpkgs.nixlore.dev>
In-Reply-To: <426309.rc2215268201@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.rc2215268201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216276841
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,21 +1,18 @@
> [...]
> 
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- Tested, as applicable:
> +- Tested:

That's a fair point. I think the split will do a better job at clarifying this. However, I don't think removing the clarification entirely is a good idea for the short term.
