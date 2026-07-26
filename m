From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octodns-providers.porkbun: init at 0.1.0
Date: Sun, 26 Jul 2026 22:13:59 +0000
Message-ID: <517510.rc3653553645@nixpkgs.nixlore.dev>
In-Reply-To: <517510.patch.0e6e424ddf4d@nixpkgs.nixlore.dev>
References: <517510@nixpkgs.nixlore.dev> <517510.patch.0e6e424ddf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517510#discussion_r3653553645
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octodns/providers/porkbun/package.nix b/pkgs/by-name/oc/octodns/providers/porkbun/package.nix

```suggestion
    platforms = lib.platforms.all;
    teams = [ lib.teams.octodns ];
```

Could you please add the `octodns` packaging team as maintainers as well? :)
