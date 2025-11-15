From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midish: init at 1.4.1
Date: Sat, 15 Nov 2025 12:01:14 +0000
Message-ID: <461879.rc2529845395@nixpkgs.nixlore.dev>
In-Reply-To: <461879.patch.e7d5b2abac08@nixpkgs.nixlore.dev>
References: <461879@nixpkgs.nixlore.dev> <461879.patch.e7d5b2abac08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461879#discussion_r2529845395
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midish/package.nix b/pkgs/by-name/mi/midish/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "MIDI sequencer/filter for Unix-like operating systems";
> +    homepage = "https://midish.org/";
> +    license = licenses.bsd1;
> +    maintainers = with maintainers; [ iwanb ];

```suggestion
  meta = {
    description = "MIDI sequencer/filter for Unix-like operating systems";
    homepage = "https://midish.org/";
    license = lib.licenses.bsd1;
    maintainers = with lib.maintainers; [ iwanb ];
```
