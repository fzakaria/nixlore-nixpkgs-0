From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.7.2 -> 0.7.6
Date: Sat, 14 Nov 2026 23:08:35 +0000
Message-ID: <581441.c6885663088@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441#issuecomment-6885663088
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The dialog windows don't seem to have the proper WM hints, which causes my tiling WM not to make them floating and mess them up.
> 
> The class string is also wrong, but this is probably our fault:
> 
> ```diff
> --WM_CLASS(STRING) = "SC Controller", "SC Controller"
> ++WM_CLASS(STRING) = ".sc-controller-wrapped", ".sc-controller-wrapped"
> ```
I am unsure of how, or where to set this. Do you also have a problem with that on 0.7.6 or just on 1.x?
