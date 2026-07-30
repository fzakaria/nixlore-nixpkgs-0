From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Thu, 30 Jul 2026 13:06:39 +0000
Message-ID: <546204.c5131196386@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5131196386
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two venues to fix this:
> 
>     * [firefox/wrapper: inject gsettings schema paths into XDG_DATA_DIRS #546288](https://github.com/NixOS/nixpkgs/pull/546288) (release-26.05, more targeted, not a backport)
> 
>     * [[Backport staging-26.05] wrapGAppsHook: prepare for structuredAttrs #546281](https://github.com/NixOS/nixpkgs/pull/546281) (staging, backport)

#546288 just arrived on my system and its resolved.
