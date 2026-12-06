From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxy-switchboard-server/client: init at 0.3.1
Date: Sun, 06 Dec 2026 21:58:52 +0000
Message-ID: <595568.rc4819070781@nixpkgs.nixlore.dev>
In-Reply-To: <595568.patch.789a53a585bd@nixpkgs.nixlore.dev>
References: <595568@nixpkgs.nixlore.dev> <595568.patch.789a53a585bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595568#discussion_r4819070781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxy-switchboard-client/package.nix b/pkgs/by-name/pr/proxy-switchboard-client/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "CLI client for the ProxySwitchboard proxy server";
> +    homepage = "https://github.com/yueyinqiu/ProxySwitchboard";
> +    license = lib.licenses.mit;
> +    mainProgram = "ProxySwitchboard.Client";
> +    maintainers = [ lib.maintainers.yueyinqiu ];
> +    # platforms inherited from dotnet-sdk.

```suggestion
```
from the wrapper, but fine without a comment.
