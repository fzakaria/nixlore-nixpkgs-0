From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Mon, 01 Sep 2025 12:44:24 +0000
Message-ID: <436779.rc2313861827@nixpkgs.nixlore.dev>
In-Reply-To: <436779.rc2313690541@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev> <436779.rc2313690541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#discussion_r2313861827
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -32,21 +32,21 @@ in
> [...]
> -    release."1.18.1".sha256 = "sha256-rrIv/mVC0Ez3nU7fpnzwduIC3tI6l73DjgAbv1gd2v0=";
> -    release."1.17.0".sha256 = "sha256-J8FJBeaB+2HtHjrkgNzOZJngZ2AcYU+npL9Y1HNPnzo=";
> -    release."1.15.2".sha256 = "sha256-+sQYQiN3n+dlzXzi5opOjhkJZqpkNwlHZcUjaUM6+xQ=";
> -    release."1.15.0".sha256 = "sha256-vpQzbkDqJPCmaBmXcBnzlWGS7djW9wWv8xslkIlXgP0=";
> -    release."1.13.7".sha256 = "sha256-0QbOEnrRCYA2mXDGRKe+QYCXSESLJvLzRW0Iq+/3P9Y=";
> -    release."1.12.0".sha256 = "sha256-w4JzLZB8jcxw7nA7AfgU9jTZTr6IYUxPU5E2vNIFC4Q=";
> -    release."1.11.4".sha256 = "sha256-dyzEpzokgffsF9lt+FZgUlcZEuAb70vGuHfGUtjZYIM=";
> +    release."3.0.1".hash = "sha256-UY1Xti4i6RY9Xh+6T9Uxdoul02/ndvIN1e2eClwegPU=";

Sorry but the more you write, the less convincing you are.

> do a full sweep of coq derivations and remove unused version

Please do understand that there exist coq derivations outside of `nixpkgs`.

---

Please only do what the PR title suggest: add support for `hash` in addition to `sha256`. The rest might be discussed separately and designed thoroughly.
