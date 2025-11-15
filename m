From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-orc: 2.1.2 -> 2.2.1, arrow-cpp: 20.0.0 -> 22.0.0
Date: Sat, 15 Nov 2025 15:28:48 +0000
Message-ID: <461569.rc2529957230@nixpkgs.nixlore.dev>
In-Reply-To: <461569.patch.6fc68741ff63@nixpkgs.nixlore.dev>
References: <461569@nixpkgs.nixlore.dev> <461569.patch.6fc68741ff63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461569#discussion_r2529957230
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
> @@ -14,32 +14,32 @@
>    nlohmann_json,
>    openssl,
>    pkg-config,
> -  protobuf_31,
> +  protobuf,

To clarify my [comment](https://github.com/NixOS/nixpkgs/pull/461572#issuecomment-3536122029) in the other (duplicate?) PR:
google-cloud-cpp currently does not work with protobuf > 31, so I doubt this change will work.
