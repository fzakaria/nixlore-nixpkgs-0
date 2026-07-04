From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: add header feature to nrd to inject a custom headers
Date: Sat, 04 Jul 2026 10:21:27 +0000
Message-ID: <535662.rc3522983958@nixpkgs.nixlore.dev>
In-Reply-To: <535662.rc3522977673@nixpkgs.nixlore.dev>
References: <535662@nixpkgs.nixlore.dev> <535662.rc3522977673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535662#discussion_r3522983958
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/header.html b/doc/doc-support/header.html
> @@ -0,0 +1,7 @@
> +
> +    <nav class="manual-header--tabs">
> +        Nixpkgs <#>
> +        NixOS <https://nixos.org/manual/nixos/stable/>

I'll have a look if we can inject the version here. 
If it's not trivially possible I think it's okay to do it in a follow up PR
