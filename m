From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gdal: 3.12.4 -> 3.13.1
Date: Thu, 16 Jul 2026 10:42:11 +0000
Message-ID: <539532.c4990919021@nixpkgs.nixlore.dev>
In-Reply-To: <539532@nixpkgs.nixlore.dev>
References: <539532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539532#issuecomment-4990919021
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @imincik In that case please find another way to address the security issues.
> 
> What about trying to apply patches instead:
> 
>     * [OSGeo/gdal@a791f70](https://github.com/OSGeo/gdal/commit/a791f70f8eaec540974ec989ca6fb00266b7646c)
> 
>     * [OSGeo/gdal@9491e79](https://github.com/OSGeo/gdal/commit/9491e794f1757f08063ea2f7a274ad2994afa636)
> 
>     * [OSGeo/gdal@184f77d](https://github.com/OSGeo/gdal/commit/184f77dbcc74118c062c05e464c88161d3c37b9b)
> 
>     * [OSGeo/gdal@a791f70](https://github.com/OSGeo/gdal/commit/a791f70f8eaec540974ec989ca6fb00266b7646c)

@dotlambda , it looks to me that all those security patches are already included in [gdal 3.12.4](https://github.com/OSGeo/gdal/commits/v3.12.4/).
