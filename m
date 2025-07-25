From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-daemon: init at 3.3.1
Date: Fri, 25 Jul 2025 09:20:08 +0000
Message-ID: <428103.rc2230609208@nixpkgs.nixlore.dev>
In-Reply-To: <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
References: <428103@nixpkgs.nixlore.dev> <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428103#discussion_r2230609208
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-daemon/package.nix b/pkgs/by-name/ed/eduvpn-daemon/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "OpenVPN & WireGuard Management Daemon";
> +    homepage = "https://${src.domain}/${src.owner}/${src.repo}";
> +    license = lib.licenses.mit;
> +    changelog = "https://${src.domain}/${src.owner}/${src.repo}/src/tag/${version}/CHANGES.md";
> +    platforms = platforms.all;

```suggestion
    platforms = lib.platforms.all;
```
