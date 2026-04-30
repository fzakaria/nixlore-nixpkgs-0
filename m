From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Thu, 30 Apr 2026 18:40:56 +0000
Message-ID: <507670.c4355275740@nixpkgs.nixlore.dev>
In-Reply-To: <507670@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#issuecomment-4355275740
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So, someone (me?) will have to monitor the PyPI releases and update manually.
> 
> Does a custom updateScript feel worth the effort here?

Perhaps! I can look into that! There's a bit of complexity like parsing the build script for the python stuff to find the link to that random XML parser JAR thing, etc. But I would like to automate it.
