From: "lucyferu" <lucyferu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 05 Oct 2025 20:55:36 +0000
Message-ID: <437992.c3369323603@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3369323603
X-GitHub-Login: lucyferu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically i'm overriding the insecure warning
> 
>     nixpkgs.config.permittedInsecurePackages = [ # needed until new stremio frontend is stable
>         "qtwebengine-5.15.19"
>     ];

When I do that, my laptop fan start spinning like crazy, the rebuild slows down to the point of getting stuck and all I can do is Ctrl+C everything and redo a build without Stremio (and qtwebengine).
