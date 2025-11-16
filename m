From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logana: Init at 1.0.1
Date: Sun, 16 Nov 2025 16:00:32 +0000
Message-ID: <462283.rc2532048829@nixpkgs.nixlore.dev>
In-Reply-To: <462283.patch.86aa9b4e0432@nixpkgs.nixlore.dev>
References: <462283@nixpkgs.nixlore.dev> <462283.patch.86aa9b4e0432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462283#discussion_r2532048829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logana/package.nix b/pkgs/by-name/lo/logana/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    tag = version;
> +    hash = "sha256-Ke5QTJutGB4f4tnH8CekDXVA1CDU9jkIlGiBhnLxb5c=";
> +  };
> +
> +  cargoHash = "sha256-usn4tk4fdiu5dvbwF/8HnJOWH5OWtETXBHpUj/0GbZw=";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/208242
