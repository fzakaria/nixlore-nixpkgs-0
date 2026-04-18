From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymystem3: drop
Date: Sat, 18 Apr 2026 22:58:39 +0000
Message-ID: <511029.rc3105967894@nixpkgs.nixlore.dev>
In-Reply-To: <511029.patch.f4c9c0b15a1e@nixpkgs.nixlore.dev>
References: <511029@nixpkgs.nixlore.dev> <511029.patch.f4c9c0b15a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511029#discussion_r3105967894
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -419,6 +419,7 @@ mapAliases {
>    pymelcloud = throw "'pymelcloud' has been renamed to/replaced by 'python-melcloud'"; # Converted to throw 2025-10-29
>    PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
>    pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
> +  pymysystem3 = throw "'pymysystem3' has been removed because it is broken and unmaintained"; # Aded 2026-04-19

```suggestion
  pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
```

👀
