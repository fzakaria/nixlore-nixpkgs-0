From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox: init at 0.717.0.7170982
Date: Sat, 04 Jul 2026 17:18:48 +0000
Message-ID: <491420.rc3523581489@nixpkgs.nixlore.dev>
In-Reply-To: <491420.patch.a42a8768d28f@nixpkgs.nixlore.dev>
References: <491420@nixpkgs.nixlore.dev> <491420.patch.a42a8768d28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491420#discussion_r3523581489
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roblox/package.nix b/pkgs/by-name/ro/roblox/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchzip {
> +    url = "https://web.archive.org/web/20260604191635/http://setup.rbxcdn.com/mac/arm64/version-b6bc8a3f6c184e6f-RobloxPlayer.zip";
> +    stripRoot = false;
> +    hash = "sha256-l2p7zSjV8bZvetQyVVjRdy693hVk7SrBHxeGgIv1GdE=";
> +  };

@Hythera Do you know if roblox removed this url? Because it's not returning anymore.

```
trying https://web.archive.org/web/20260604191635/http://setup.rbxcdn.com/mac/arm64/version-b6bc8a3f6c184e6f-RobloxPlayer.zip
curl: (28) Failed to connect to web.archive.org port 443 after 75172 ms: Could not connect to server
Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
curl: (28) Failed to connect to web.archive.org port 443 after 75003 ms: Could not connect to server
Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
curl: (28) Failed to connect to web.archive.org port 443 after 75222 ms: Could not connect to server
Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
curl: (28) Failed to connect to web.archive.org port 443 after 75003 ms: Could not connect to server
error: cannot download source from any mirror
```
