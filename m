From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimodem: modernize
Date: Sun, 08 Nov 2026 14:59:43 +0000
Message-ID: <584947.rc4506647790@nixpkgs.nixlore.dev>
In-Reply-To: <584947.patch.4e56f2380387@nixpkgs.nixlore.dev>
References: <584947@nixpkgs.nixlore.dev> <584947.patch.4e56f2380387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584947#discussion_r4506647790
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimodem/package.nix b/pkgs/by-name/mi/minimodem/package.nix
> @@ -6,45 +6,38 @@
> [...]
>    pname = "minimodem";
>  
>    src = fetchFromGitHub {
>      owner = "kamalmostafa";
>      repo = "minimodem";
> -    rev = "${pname}-${version}";
> -    sha256 = "1b5xy36fjcp7vkp115dpx4mlmqg2fc7xvxdy648fb8im953bw7ql";
> +    rev = "minimodem-${finalAttrs.version}";

```suggestion
    tag = "minimodem-${finalAttrs.version}";
```
