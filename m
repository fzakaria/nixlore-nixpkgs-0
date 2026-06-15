From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmedeus: init at 5.0.3
Date: Mon, 15 Jun 2026 07:46:16 +0000
Message-ID: <531663.rc3411783528@nixpkgs.nixlore.dev>
In-Reply-To: <531663.rc3409744533@nixpkgs.nixlore.dev>
References: <531663@nixpkgs.nixlore.dev> <531663.rc3409744533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531663#discussion_r3411783528
X-GitHub-Login: Hi-Timofey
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

Thanks. Didn't notice
