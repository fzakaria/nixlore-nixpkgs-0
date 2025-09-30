From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Tue, 30 Sep 2025 20:50:39 +0000
Message-ID: <447549.rc2392804171@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2392762081@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2392762081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2392804171
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tfctl/default.nix b/pkgs/applications/networking/cluster/tfctl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    for shell in bash zsh fish ; do
> +      $out/bin/tfctl completion "$shell" > "tfctl.$shell"
> +    done
> +
> +    installShellCompletion tfctl.{bash,zsh,fish}
> +  '';
> +
> +  meta = with lib; {

ce5de7fa63f96ee6613203515a325abc77a82d14
