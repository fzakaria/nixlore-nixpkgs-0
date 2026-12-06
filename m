From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxy-switchboard-server/client: init at 0.3.1
Date: Sun, 06 Dec 2026 22:00:44 +0000
Message-ID: <595568.rc4819077804@nixpkgs.nixlore.dev>
In-Reply-To: <595568.patch.387461cc0b26@nixpkgs.nixlore.dev>
References: <595568@nixpkgs.nixlore.dev> <595568.patch.387461cc0b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595568#discussion_r4819077804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxy-switchboard-server/package.nix b/pkgs/by-name/pr/proxy-switchboard-server/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "A local proxy server whose upstream can be switched on the fly";
> +    homepage = "https://github.com/yueyinqiu/ProxySwitchboard";
> +    license = lib.licenses.mit;
> +    mainProgram = "ProxySwitchboard.Server";
> +    maintainers = [ lib.maintainers.yueyinqiu ];
> +    # platforms inherited from dotnet-sdk.

```suggestion
```
