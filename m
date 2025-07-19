From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Sat, 19 Jul 2025 05:53:44 +0000
Message-ID: <426308.rc2217161983@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2217161983
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +  pname = "azure-pipelines-agent";
> +  version = "4.259.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "azure-pipelines-agent";
> +    tag = "v${version}";
> +    hash = "sha256-7wd7fYI/cCfAz3usUzH6pyJ5mVAPpo6LNlbXOYcZ47k=";

```diff
@@ -24,7 +24,7 @@ buildDotnetModule rec {
     owner = "microsoft";
     repo = "azure-pipelines-agent";
     tag = "v${version}";
-    hash = "sha256-7wd7fYI/cCfAz3usUzH6pyJ5mVAPpo6LNlbXOYcZ47k=";
+    hash = "sha256-CVZBFhTLr5NTbbCBAJwlgaUI8UZ3H4V2PTD9TftLbVY=";
     leaveDotGit = true;
   };
```
