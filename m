From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsstail-py: init at 0.6.0
Date: Sun, 03 Aug 2025 20:57:34 +0000
Message-ID: <430751.rc2250133663@nixpkgs.nixlore.dev>
In-Reply-To: <430751.r3082357116@nixpkgs.nixlore.dev>
References: <430751@nixpkgs.nixlore.dev> <430751.r3082357116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430751#discussion_r2250133663
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsstail-py/default.nix b/pkgs/development/python-modules/rsstail-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "A command-line syndication feed monitor ";
> +    mainProgram = "rsstail";
> +    homepage = "https://github.com/gvalkov/rsstail.py";
> +    changelog = "https://github.com/gvalkov/rsstail.py/releases/tag/v${version}";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [zoriya];
> +  };

```suggestion
  meta = {
    description = "Command-line syndication feed monitor";
    mainProgram = "rsstail";
    homepage = "https://github.com/gvalkov/rsstail.py";
    changelog = "https://github.com/gvalkov/rsstail.py/releases/tag/v${version}";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ zoriya ];
  };
```
