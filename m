From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 22:21:46 +0000
Message-ID: <504873.rc3012480975@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3012480975
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  configureFlags = [ "--with-untrusted-user=${finalAttrs.jaiUser}" ];
> +
> +  meta = {
> +    description = "Lightweight jail for AI CLIs";
> +    homepage = "https://jai.scs.stanford.edu";
> +    changelog = "https://github.com/stanford-scs/jai/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

Upstream says GPL 3 or later:

https://github.com/stanford-scs/jai/blob/v0.2/COPYING#L4

```suggestion
    license = lib.licenses.gpl3Plus;
```
