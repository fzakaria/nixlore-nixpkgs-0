From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 29 Mar 2026 13:58:17 +0000
Message-ID: <489883.c4150214124@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4150214124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `services.resolved.enable` set to true in my NixOS config, which is apparently required for the Throne NixOS module to do anything polkit-related.

Could you send some screenshots or explain a little bit better how things are not working correctly?

> Or the error in `nixos-disable-setuid-request.patch` - i.e. there is another place in the `throne` GUI where root-permission will be requested.

What did you mean by this?
