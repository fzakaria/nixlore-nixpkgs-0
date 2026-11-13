From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.7.2 -> 0.7.6
Date: Fri, 13 Nov 2026 20:51:09 +0000
Message-ID: <581441.c6864615168@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441#issuecomment-6864615168
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, theming and transparency are broken for me as well, but at least the OSD and keyboard are working, now.
> 
> The dialog windows don't seem to have the proper WM hints, which causes my tiling WM not to make them floating and mess them up.
> 
> The class string is also wrong, but this is probably our fault:
> 
> ```diff
> --WM_CLASS(STRING) = "SC Controller", "SC Controller"
> ++WM_CLASS(STRING) = ".sc-controller-wrapped", ".sc-controller-wrapped"
> ```
> 
> I don't think there's any particularly interesting feature beside GTK 4, so I would rather update to 0.7.6 and postpost 1.x until the app gets in a better shape. Alternatively, we could keep the old version in a separate package.

I understand. Would you like me to make the changes, i.e. 0.7.6 instead of 1.0.8 and the class string, or would you prefer me to close this pull request?
