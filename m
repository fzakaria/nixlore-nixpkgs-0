From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: rename from LycheeSlicer
Date: Tue, 10 Feb 2026 15:03:15 +0000
Message-ID: <488478.c3878286474@nixpkgs.nixlore.dev>
In-Reply-To: <488478@nixpkgs.nixlore.dev>
References: <488478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488478#issuecomment-3878286474
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/378845 was the pr adding LycheeSlicer, and @wolfgangwalther commented about name consistency
> Also we need a bit more consistency with the name:
>
> - lychee_slicer in the folder name
> - lycheeSlicer in pname
> - LycheeSlicer in upstream's URL
>
> I'd say, converge on one of them. Since you can't change upstream's URL... ;)

i don't see anything about the how the package name is supposed to be UpperCamelCase

`pkgs/README.md` at the point of the pr adding LycheeSlicer (~2025-02-02):
https://github.com/NixOS/nixpkgs/blob/6c61e588d3f638696506a5bb82c1f2748682e860/pkgs/README.md?plain=1#L346-L364

no one is making fun of you, I'm just cleaning up packages that don't fit the package naming conventions
