From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service.tests: add to passthru.tests
Date: Tue, 14 Jul 2026 19:33:44 +0000
Message-ID: <541823.rc3582063620@nixpkgs.nixlore.dev>
In-Reply-To: <541823@nixpkgs.nixlore.dev>
References: <541823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541823#discussion_r3582063620
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service.nix b/nixos/tests/matrix/matrix-authentication-service.nix
> @@ -67,7 +67,7 @@ in
>  
>    name = "matrix-authentication-service-upstream";
>    meta = {
> -    teams = [ lib.teams.matrix ];
> +    maintainers = [ lib.teams.matrix.members ];

```suggestion
    maintainers = lib.teams.matrix.members;
```
