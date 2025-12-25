From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: Update uwsm bin path
Date: Thu, 25 Dec 2025 16:35:47 +0000
Message-ID: <471349.c3691588560@nixpkgs.nixlore.dev>
In-Reply-To: <471349@nixpkgs.nixlore.dev>
References: <471349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471349#issuecomment-3691588560
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I'd rather allow the UWSM module to function without defining `waylandCompositors`. Reason being, that option is too limited to allow fine-grained control. See https://github.com/Vladimir-csp/uwsm/issues/186#issuecomment-3675449373 for more info.
> 
> If that happens, we can simply use the hyprland provided .desktop files (both with and without uwsm) and avoid this inconsistency in the future.
> 
> CC UWSM module maintainers: @kai-tub @johnrtitor 

I don't quite understand how we will take the used one hyprland Hyprland (uwsm).desktop file in nixos
