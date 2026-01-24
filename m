From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.50
Date: Sat, 24 Jan 2026 19:06:26 +0000
Message-ID: <483405.rc2724506523@nixpkgs.nixlore.dev>
In-Reply-To: <483405.patch.7a9df48193f2@nixpkgs.nixlore.dev>
References: <483405@nixpkgs.nixlore.dev> <483405.patch.7a9df48193f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483405#discussion_r2724506523
X-GitHub-Login: sikmir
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

```suggestion
  meta = {
    description = "Hayase is a bring your own torrent streaming application primarily geared towards anime watchers";
    homepage = "https://hayase.watch";
    license = lib.licenses.bsl11;
    maintainers = [ lib.maintainers.flaxeneel2 ];
```
