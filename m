From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:44:04 +0000
Message-ID: <440052.rc2456995392@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2456995392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/elm-srcs.nix b/pkgs/by-name/co/concourse/elm-srcs.nix
> @@ -0,0 +1,157 @@
> [...]
> +    version = "1.0.3";
> +  };
> +
> +  "elm-community/graph" = {
> +    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
> +    version = "6.0.0";
> +  };
> +

```suggestion
  "NoRedInk/elm-simple-fuzzy" = {
    sha256 = "17nzrwaax86db0fg6sdiqzsrkmsczdi9q3xmp7i7yinin42b52dq";
    version = "1.0.3";
  };
  "elm-community/graph" = {
    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
    version = "6.0.0";
  };
```
Would be nice if we could exclude the new lines and use hash with sri hashes
