From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Wed, 24 Jun 2026 05:50:08 +0000
Message-ID: <534663.rc3464838607@nixpkgs.nixlore.dev>
In-Reply-To: <534663.patch.43ea0ebc2ffb@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev> <534663.patch.43ea0ebc2ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#discussion_r3464838607
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/briefcase/default.nix b/pkgs/development/python-modules/briefcase/default.nix

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> * `meta.description` must:
>   * [ ... ]
>   * Not end with a period (or any punctuation for that matter).

```suggestion
    description = "Tools to support converting a Python project into a standalone native application";
```
