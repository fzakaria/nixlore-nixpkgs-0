From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Tue, 21 Oct 2025 17:31:40 +0000
Message-ID: <453542.rc2449151917@nixpkgs.nixlore.dev>
In-Reply-To: <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2449151917
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hhd-dev/adjustor/";
> +    description = "Adjustor TDP plugin for Handheld Daemon";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3Only;
> +    maintainers = [ ];

```suggestion
    maintainers = [ maintainers.toast ];
```
