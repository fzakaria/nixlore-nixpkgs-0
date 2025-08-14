From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lanraragi: 0.9.21 -> 0.9.41
Date: Thu, 14 Aug 2025 00:06:15 +0000
Message-ID: <433491.c3186235299@nixpkgs.nixlore.dev>
In-Reply-To: <433491@nixpkgs.nixlore.dev>
References: <433491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433491#issuecomment-3186235299
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw in this version the thumbnail generation issue in #337669 seems to be fixed on the default settings. (for me)
> 
> Previously, the thumbnails didn't load even on the default settings.
> 
> As for changing the data directory, I think we'll have to rewrite the service definitions, because it is currently using `DynamicUser` which is pretty restrictive.
> 
> Sadly I don't have much experience writing systemd services & NixOS modules (the lanraragi module is the only non-trivial one I've written).

I did notice that and i tried to mess around with the service and the WorkingDirectory and Home of the user, in vain.

If we're ending up changing the module, may I also suggest the patches to allow /lib/LANraragi/Plugin to be also copied to /var/private/lanraragi? The way it's done, it's impossible for a custom plugin to be added.

I admit I haven't looked into the code much but it sounds simple.
