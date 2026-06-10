From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 10 Jun 2026 16:59:41 +0000
Message-ID: <530421.rc3390068050@nixpkgs.nixlore.dev>
In-Reply-To: <530421.rc3389961219@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev> <530421.rc3389961219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#discussion_r3390068050
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  meta = {
> +    description = "Python bindings for Sail, a Spark-compatible compute engine on Apache Arrow and DataFusion";
> +    homepage = "https://github.com/lakehq/sail";
> +    changelog = "https://github.com/lakehq/sail/blob/v${finalAttrs.version}/docs/reference/changelog/index.md";
> +    license = lib.licenses.asl20;
> +    mainProgram = "sail";
> +    maintainers = [ lib.maintainers.davidlghellin ];
> +  };

```
  echo "── result points to ──" && readlink result && \
  echo "\n── bin/sail (Python wrapper, 699 B) ──" && ls -la result/bin/sail && \
  echo "\n── wrapper contents ──" && cat result/bin/sail && \
  echo "\n── running it ──" && ./result/bin/sail --version
```
https://github.com/user-attachments/assets/bf8371be-4a74-44e7-bf94-0b03e7ba784a
