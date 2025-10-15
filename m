From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Wed, 15 Oct 2025 17:06:55 +0000
Message-ID: <452228.c3407454774@nixpkgs.nixlore.dev>
In-Reply-To: <452228@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#issuecomment-3407454774
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about
```nix
platforms = with lib.platforms; linux ++ drawin;
```
