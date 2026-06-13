From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmytoes: init at 0.5.1
Date: Sat, 13 Jun 2026 06:06:38 +0000
Message-ID: <531241.rc3407522818@nixpkgs.nixlore.dev>
In-Reply-To: <531241.patch.0aa54ed1134b@nixpkgs.nixlore.dev>
References: <531241@nixpkgs.nixlore.dev> <531241.patch.0aa54ed1134b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531241#discussion_r3407522818
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmytoes/package.nix b/pkgs/by-name/al/allmytoes/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Provides thumbnails by using the freedesktop-specified thumbnail database (aka XDG standard).";
> +    homepage = "https://gitlab.com/allmytoes/allmytoes";

Please add a `mainProgram`

```suggestion
    homepage = "https://gitlab.com/allmytoes/allmytoes";
    mainProgram = "allmytoes";
```
