From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Wed, 03 Dec 2025 04:21:39 +0000
Message-ID: <458290.c3605031115@nixpkgs.nixlore.dev>
In-Reply-To: <458290@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#issuecomment-3605031115
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this relevant enough for inclusion in Nixpkgs?
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.[^1]
> 
> [^1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Thanks for raising this - it's a fair question. Here's my thinking:

I'm the author of filera and I'm committed to maintaining it long-term in nixpkgs. This isn't a one-off contribution - I'm planning to continue contributing to nixpkgs and NixOS is my daily driver.

As for the use case: batch file renaming with preview is something people need pretty regularly. There are CLI tools like rename and mmv, but there's a gap for a modern GUI tool that's cross-platform. 

I'm also working on getting filera into Homebrew, AUR, and other channels. I started with nixpkgs because it's what I use personally, not because it's a smaller audience.

The package itself is straightforward - it's a Tauri app with simple dependencies, so it shouldn't create maintenance burden for the project.

I get that it's hard to predict if people will use it, especially early on. But I think nixpkgs benefits from having actively maintained packages with committed maintainers, even if they start small. I'm here for the long haul.

Let me know what you think. Happy to discuss further.
