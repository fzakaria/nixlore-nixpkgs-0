From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.12.3 -> 0.12.5
Date: Sat, 31 Oct 2026 23:28:11 +0000
Message-ID: <581266.c6550580106@nixpkgs.nixlore.dev>
In-Reply-To: <581266@nixpkgs.nixlore.dev>
References: <581266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581266#issuecomment-6550580106
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this from an intermediate build caught my interest:
> 
> ```
> ┃        > Checking runtime dependencies for chromadb-0.6.3-py3-none-any.whl
> ┃        >   - posthog not installed
> ```
> 
> perhaps vectorcode overrides chromadb with an older version?

This is indeed what they do, with 0.6.3 from January 2025. There is a issue about it:
https://github.com/Davidyz/VectorCode/issues/247
