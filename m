From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 02 Sep 2026 08:06:10 +0000
Message-ID: <552047.rc3912025568@nixpkgs.nixlore.dev>
In-Reply-To: <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3912025568
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/update.sh b/pkgs/development/compilers/chicken/common/update.sh
> @@ -0,0 +1,32 @@
> [...]
> +#   usage: ./update.sh <chicken major version>
> +
> +if (len(ARGV) !== 1) {
> +  echo "usage: $0 <chicken major version>" >&2
> +  exit 2
> +}
> +
> +var channel = ARGV[0]

```suggestion
var chicken_major_version = ARGV[0]
```
