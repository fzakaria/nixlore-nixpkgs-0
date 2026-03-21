From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:35:16 +0000
Message-ID: <491912.rc2969950127@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969950127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xwiki.nix b/nixos/tests/xwiki.nix
> @@ -0,0 +1,51 @@
> [...]
> +        sleep 2
> +      done
> +      test "$code" != "202"
> +    """))
> +    print(machine.succeed("echo '==== headers ===='; cat /tmp/xwiki-headers.txt || true"))
> +    print(machine.succeed("echo '==== body (full begin) ===='; cat /tmp/xwiki-body.html || true; echo '==== body (full end) ===='"))
> +    print(machine.succeed("echo '==== redirect headers ===='; cat /tmp/xwiki-redirect-headers.txt || true"))
> +    print(machine.succeed("echo '==== redirect body (full begin) ===='; cat /tmp/xwiki-redirect-body.html || true; echo '==== redirect body (full end) ===='"))

Please remove the debugging code.
