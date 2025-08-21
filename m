From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tetrio: Insanely laggy after system rebuild, unstable branch (Wayland)
Date: Thu, 21 Aug 2025 00:36:36 +0000
Message-ID: <434903.c3208550817@nixpkgs.nixlore.dev>
In-Reply-To: <434903@nixpkgs.nixlore.dev>
References: <434903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434903#issuecomment-3208550817
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry I took so long!

I did an `echo $NIXOS_OZONE_WL` to see if it was set and it was, so I didn't explicitly try it, but now I did and it's the same :( I tried running it with `NIXOS_OZONE_WL=0` because it used to lag my game very badly (recall #309293, which btw the `--in-process-gpu` flag doesn't work anymore for me, in case that's relevant i can go more in depth)

###### (edit: I just realized the issue I linked doesn't say much about that flag, other than a mention from [issue #1268 on tetrio/issues](https://github.com/tetrio/issues/issues/1268) which is the issue I was thinking of. Again idk how relevant this is but just in case)

`--disable-gpu-sandbox` also doesn't fix the problem, nor does using it together with explicit `NIXOS_OZONE_WL=1`. Disabling `NIXOS_OZONE_WL` and using the flag doesn't do anything either
