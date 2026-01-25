From: "flaxeneel2" <flaxeneel2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.50
Date: Sun, 25 Jan 2026 01:11:19 +0000
Message-ID: <483405.rc2724751799@nixpkgs.nixlore.dev>
In-Reply-To: <483405.rc2724506523@nixpkgs.nixlore.dev>
References: <483405@nixpkgs.nixlore.dev> <483405.rc2724506523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483405#discussion_r2724751799
X-GitHub-Login: flaxeneel2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayase/package.nix b/pkgs/by-name/ha/hayase/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Hayase is a bring your own torrent streaming application primarily geared towards anime watchers";
> +    homepage = "https://hayase.watch";
> +    license = licenses.bsl11;
> +    maintainers = [
> +      maintainers.flaxeneel2
> +    ];

Thank you! I have implemented the suggestion on commit [7a9df4](https://github.com/NixOS/nixpkgs/commit/7a9df48193f233571548c72446213cc6f3ec97bf)
