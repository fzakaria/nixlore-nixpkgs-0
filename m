From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signls: init at 0.7.1
Date: Wed, 24 Dec 2025 08:15:19 +0000
Message-ID: <473665.rc2645098223@nixpkgs.nixlore.dev>
In-Reply-To: <473665.patch.064cac389574@nixpkgs.nixlore.dev>
References: <473665@nixpkgs.nixlore.dev> <473665.patch.064cac389574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473665#discussion_r2645098223
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signls/package.nix b/pkgs/by-name/si/signls/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A non-linear, generative midi sequencer in the terminal :infinity";

```suggestion
    description = "Non-linear, generative midi sequencer in the terminal";
```
