From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Mon, 18 May 2026 21:19:50 +0000
Message-ID: <511890.c4482317135@nixpkgs.nixlore.dev>
In-Reply-To: <511890@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#issuecomment-4482317135
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And this may be a little offtopic for this PR but it would be really nice to have the SSO plugin included: For example:
> 
> ```
>   ssoPlugin = fetchFromGitHub {
>     owner = "cryptpad";
>     repo = "sso";
>     rev = "0.5.1";
>     hash = "...";
>   };
> ```
> 
> In postinstall:
> 
> ```
>     mkdir -p "$out/lib/node_modules/cryptpad/lib/plugins/sso"
>     cp -R ${ssoPlugin}/. "$out/lib/node_modules/cryptpad/lib/plugins/sso/"
> ```

Hi,

I think is good idea im go to check that.

Best Regards
