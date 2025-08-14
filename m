From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Thu, 14 Aug 2025 01:00:37 +0000
Message-ID: <426803.c3186325594@nixpkgs.nixlore.dev>
In-Reply-To: <426803@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#issuecomment-3186325594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please add
> 
> ```
>   postPatch = ''
>     substituteInPlace pubspec.yaml \
>       --replace-fail "generate: true" "generate: false"
>   '';
> 
>   preBuild = ''
>     substituteInPlace pubspec.yaml \
>       --replace-fail "generate: false" "generate: true"
>   '';
> ```
> 
> related code https://github.com/NixOS/nixpkgs/blob/84ac628079fb0174624475f29d75207a1357cd20/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix#L112C1-L127C9

Thanks!
