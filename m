From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmedeus: init at 5.0.3
Date: Sun, 14 Jun 2026 15:11:25 +0000
Message-ID: <531663.rc3409744533@nixpkgs.nixlore.dev>
In-Reply-To: <531663.patch.c1fd35342b6b@nixpkgs.nixlore.dev>
References: <531663@nixpkgs.nixlore.dev> <531663.patch.c1fd35342b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531663#discussion_r3409744533
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmedeus/package.nix b/pkgs/by-name/os/osmedeus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      Osmedeus is a security focused declarative orchestration engine that simplifies complex workflow automation into auditable YAML definitions, complete with encrypted data handling, secure credential management, and sandboxed execution.
> +    '';
> +    homepage = "https://github.com/j3ssie/osmedeus";
> +    changelog = "https://github.com/j3ssie/osmedeus/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ katok ];
> +    mainProgram = "osmedeus";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows;

Windows is no longer supported (see https://docs.osmedeus.org/quickstart#windows and difference in release assets since v5)
```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
