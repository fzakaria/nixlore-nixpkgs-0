From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Tue, 09 Dec 2025 20:57:45 +0000
Message-ID: <469384.c3634259305@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3634259305
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that makes sense, I'll try it tomorrow, just turned off my PC.

Michele Guerini Rocco ***@***.***> schrieb am Di., 9. Dez.
2025, 21:54:

> *rnhmjoj* left a comment (NixOS/nixpkgs#469384)
> <https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3634244101>
>
> You can test the module
> <https://nixos.org/manual/nixos/stable/#sec-replace-modules> without
> rebuild the system with this branch.
> If you have time, of course, try adding something like this to your
> configuration:
>
> {
>   disabledModules = [ "services/network-filesystems/diod.nix" ]
>   imports = [ /path/to/your/nixpkgs/repo/nixos/modules/services/network-filesystems/diod.nix ];}
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3634244101>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AK3UEFAMEKSFBC7KTDVYKHL4A4ZHNAVCNFSM6AAAAACORFC76KVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTMMZUGI2DIMJQGE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
