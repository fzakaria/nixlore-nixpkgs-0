From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccase: init at 0.5.1
Date: Fri, 02 Oct 2026 14:46:26 +0000
Message-ID: <561703.rc4166821672@nixpkgs.nixlore.dev>
In-Reply-To: <561703.rc4166666546@nixpkgs.nixlore.dev>
References: <561703@nixpkgs.nixlore.dev> <561703.rc4166666546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561703#discussion_r4166821672
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccase/package.nix b/pkgs/by-name/cc/ccase/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-VkykOOMHUsJhfktNRfHx+kvB2331PPhT5pW5bX+kLng=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  cargoHash = "sha256-gi7CR5UUD+qUQ6wx0XepzyHHq9RH7SnsMXIKV4JoiQg=";
> +

Ok, added the version check!
