From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 26 Jul 2026 18:53:46 +0000
Message-ID: <545524.rc3653188253@nixpkgs.nixlore.dev>
In-Reply-To: <545524.patch.9d5a76102684@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev> <545524.patch.9d5a76102684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#discussion_r3653188253
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22885,6 +22885,12 @@
>      matrix = "@pschmitt:one.ems.host";
>      keys = [ { fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9"; } ];
>    };
> +  pseb = {

Per the [maintainers readme](/NixOS/nixpkgs/blob/master/maintainers/README.md), your addition to `maintainer-list.nix` should be rebased into a separate commit with the title `maintainers: add pseb` that comes before `mindwtr: init at 1.1.0`.
