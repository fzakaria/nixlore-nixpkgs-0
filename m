From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Wed, 04 Mar 2026 02:17:48 +0000
Message-ID: <458819.c3994805584@nixpkgs.nixlore.dev>
In-Reply-To: <458819@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#issuecomment-3994805584
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I just
> 
> ```diff
>      mainProgram = "udpipe";
>      platforms = lib.platforms.all;
> +    badPlatforms = [ "aarch64-linux" ];
>    };
>  })
> ```

Yeah, that would make it
