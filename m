From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Thu, 02 Jul 2026 14:21:37 +0000
Message-ID: <537781.rc3513783698@nixpkgs.nixlore.dev>
In-Reply-To: <537781.patch.a1eee2b35c78@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev> <537781.patch.a1eee2b35c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#discussion_r3513783698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -4,7 +4,8 @@
> 
> -- Create the first release note entry in this section!
> +- GCC has been updated from GCC 15 to GCC 16.
> +  This introduces some backwards incompatible changes; Refer to the [upstream porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) for details.

```suggestion
  This introduces some backwards-incompatible changes. Refer to the [upstream porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) for details.
```

or

```suggestion
  This introduces some backwards-incompatible changes; refer to the [upstream porting guide](https://gcc.gnu.org/gcc-16/porting_to.html) for details.
```
