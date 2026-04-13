From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.9.5
Date: Mon, 13 Apr 2026 13:15:04 +0000
Message-ID: <501874.rc3073218828@nixpkgs.nixlore.dev>
In-Reply-To: <501874.patch.fc5e671ac81e@nixpkgs.nixlore.dev>
References: <501874@nixpkgs.nixlore.dev> <501874.patch.fc5e671ac81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501874#discussion_r3073218828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    pushd docs
> +    mkdir -p "$doc/share/doc/zapret2"
> +    cp *.md changes*.txt "$doc/share/doc/zapret2"
> +    popd
> +
> +    wrapProgram "$ZAPRET_BASE/blockcheck2.sh" \
> +      --set ZAPRET_BASE "$ZAPRET_BASE" \
> +      --set ZAPRET_RW "$ZAPRET_RW" \

```suggestion
      --set ZAPRET_RW "/etc/zapret2" \
```
