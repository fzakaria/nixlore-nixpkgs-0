From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.0.1 -> 9.0.2
Date: Tue, 14 Apr 2026 09:41:26 +0000
Message-ID: <509540.rc3078534264@nixpkgs.nixlore.dev>
In-Reply-To: <509540.patch.fba69d970525@nixpkgs.nixlore.dev>
References: <509540@nixpkgs.nixlore.dev> <509540.patch.fba69d970525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509540#discussion_r3078534264
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/patches/default_bash.patch b/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
> @@ -1,21 +1,26 @@
> [...]
> -@@ -89,13 +89,13 @@ public class BazelRuleClassProvider {
> +@@ -87,16 +87,16 @@ public class BazelRuleClassProvider {
>       public boolean useStrictActionEnv;
>     }
>   
>  -  private static final PathFragment FALLBACK_SHELL = PathFragment.create("/bin/bash");
> -+  private static final PathFragment FALLBACK_SHELL = PathFragment.create("@defaultBash@");
> ++  private static final PathFragment FALLBACK_SHELL = PathFragment.create("@defaultBash");

```suggestion
+  private static final PathFragment FALLBACK_SHELL = PathFragment.create("@defaultBash@");
```
typo
