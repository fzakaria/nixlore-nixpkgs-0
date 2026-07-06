From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 05:37:52 +0000
Message-ID: <538502.c4889436994@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4889436994
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to discuss this first. 

Ideally there is only one syntax for admonitions in the markdown files of the nixos/nixpkgs manual.

the @NixOS/documentation-team will shortly release a set of supported markdown extensions. 
Repos like nix and nixpkgs can choose which ones they want to implement. So we can start rendering the markdown file into https://docs.nixos.org 

We might as well put the GFM admonition syntax on it. 
But I'm not sure if nixpkgs should really put both syntaxes for admonitions in place. 

What do you think? Should we move to gfm admonitions, or should we support both syntaxes in the long term? 

remark annotations have some benefits, since you can add stuff like 'collapsible' or 'tabs' which is not supported afaik for gfm admonitions
