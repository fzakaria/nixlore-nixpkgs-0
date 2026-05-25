From: "brokenglasszero" <brokenglasszero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Mon, 25 May 2026 12:05:15 +0000
Message-ID: <523427.c4534114029@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4534114029
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be 100% sure (I didn't upgrade my setup yet), are you guys hitting this issue with OUR bwrap (the one that assembles the FHS for Steam), or SteamRT3's bwrap (you have Steam Beta and enabled the SteamRT3 in the Interface settings page)?
> 
> EDIT: You can check this last one with:
> 
> ```
> ls ~/.local/share/Steam/.steam-enable-steamrt64-client
> ```
> 
> If the file exists, you have it enabled.

Not using the Steam beta/SteamRT3 and running the ls comes back with no such file or directory.
