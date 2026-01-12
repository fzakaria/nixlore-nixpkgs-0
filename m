From: "flowerysong" <flowerysong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 12 Jan 2026 17:02:30 +0000
Message-ID: <479404.rc2683132546@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2683132546
X-GitHub-Login: flowerysong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      }
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/flowerysong/OpenARC";
> +    description = "Open source library and filter for adding Authenticated Received Chain (ARC) support (RFC 8617) to email messages";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = lib.licenses.bsd2;

I don't know how pedantic nixpkgs is about license metadata, but because of the history of the software significant portions of the code are under the Sendmail Open Source License.
