From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 12:59:33 +0000
Message-ID: <545231.rc3645468032@nixpkgs.nixlore.dev>
In-Reply-To: <545231.rc3645438442@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.rc3645438442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3645468032
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --cmd dms-greeter \
> +      --bash <($out/bin/dms-greeter completion bash) \
> +      --fish <($out/bin/dms-greeter completion fish) \
> +      --zsh <($out/bin/dms-greeter completion zsh)
> +  '';
> +
> +  meta = {

Nice! Thanks for catching that.
