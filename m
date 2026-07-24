From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-filter: 25.2 -> 26.1
Date: Fri, 24 Jul 2026 15:28:09 +0000
Message-ID: <542706.c5071532231@nixpkgs.nixlore.dev>
In-Reply-To: <542706@nixpkgs.nixlore.dev>
References: <542706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542706#issuecomment-5071532231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * authentik
> 
>     * lasuite-docs

These are known broken right now

>     * netboxPlugins.netbox-custom-objects
> 
>     * python313Packages.django-countries
> 
>     * python313Packages.django-graphiql-debug-toolbar
> 
>     * python313Packages.graphene-django

and those 4 I could build locally after rebasing on master, too. So not sure why they failed in CI.
