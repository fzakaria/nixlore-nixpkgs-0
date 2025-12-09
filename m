From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Tue, 09 Dec 2025 20:53:52 +0000
Message-ID: <469384.c3634244101@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3634244101
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can [test the module](https://nixos.org/manual/nixos/stable/#sec-replace-modules) without rebuild the system with this branch.
If you have time, of course, try adding something like this to your configuration:
```nix
{
  disabledModules = [ "services/network-filesystems/diod.nix" ]
  imports = [ /path/to/your/nixpkgs/repo/nixos/modules/services/network-filesystems/diod.nix ];
}
```
