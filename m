From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-public-proxy: 1.11.5 -> 1.12.1
Date: Wed, 23 Jul 2025 01:16:41 +0000
Message-ID: <427330.c3105306524@nixpkgs.nixlore.dev>
In-Reply-To: <427330@nixpkgs.nixlore.dev>
References: <427330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427330#issuecomment-3105306524
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it might not be backwards compatible and needs a manual check to verify that it still Just Works in a NixOS deployment.

> Previously it would use the host header, which you could override from your reverse proxy if you wanted to customise it.
>
> Now by default the public base URL is set in your docker-compose.yml file ([see example here](https://github.com/alangrainger/immich-public-proxy/blob/main/docker-compose.yml)).
>
> If you want to override this dynamically (for example if you're serving the same IPP instance on multiple domains), you can remove this env variable, and instead set it as a publicBaseUrl header on the request from your reverse proxy to IPP. Make sure to remove the env variable as it takes precedence.
