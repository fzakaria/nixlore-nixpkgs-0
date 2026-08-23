From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: add linking exception
Date: Sun, 23 Aug 2026 16:52:25 +0000
Message-ID: <555691.rc3839055582@nixpkgs.nixlore.dev>
In-Reply-To: <555691.patch.130ca7de82ac@nixpkgs.nixlore.dev>
References: <555691@nixpkgs.nixlore.dev> <555691.patch.130ca7de82ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555691#discussion_r3839055582
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1035,6 +1029,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Lesser General Public License For Linguistic Resources";
>      };
>  
> +    libgit2LinkingException = {
> +      fullName = "libgit2 Linking Exception";
> +      url = "https://github.com/libgit2/libgit2/blob/0551dfd4ad989b6a3d5683c0d4cf326c6efef929/COPYING";
> +    };
> +

This exception has an spdxId, please make use of that.
```suggestion
    gccException20 = {
      spdxId = "GCC-exception-2.0";
      fullName = "GCC Runtime Library exception 2.0";
    };
```
