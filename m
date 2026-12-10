From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: propagate findlib
Date: Thu, 10 Dec 2026 09:08:00 +0000
Message-ID: <586268.rc4869890887@nixpkgs.nixlore.dev>
In-Reply-To: <586268.patch.94878b6df070@nixpkgs.nixlore.dev>
References: <586268@nixpkgs.nixlore.dev> <586268.patch.94878b6df070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586268#discussion_r4869890887
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
> @@ -76,7 +76,10 @@ let
>    ocamlBuildInputs = [
>      ocamlPackages.findlib
>    ];

If it's already listed below, there is no point to keeping it there.

```suggestion
```
