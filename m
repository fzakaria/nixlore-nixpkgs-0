From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bar-rs: init at unstable-2025-11-19
Date: Fri, 08 Aug 2025 18:24:40 +0000
Message-ID: <429052.rc2263738299@nixpkgs.nixlore.dev>
In-Reply-To: <429052.patch.8a547feb0ef6@nixpkgs.nixlore.dev>
References: <429052@nixpkgs.nixlore.dev> <429052.patch.8a547feb0ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429052#discussion_r2263738299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bar-rs/package.nix b/pkgs/by-name/ba/bar-rs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "bar-rs";
> +  version = "unstable-2025-08-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "faervan";
> +    repo = "bar-rs";
> +    rev = "ebe8363cb173f6d4e0bb5d1396486c684a0a1008";
> +    sha256 = "sha256-Kl6UYOElb+V9wdQ8CqprghgQREiK6VPM/50S7dCtafY=";

```suggestion
    hash = "sha256-Kl6UYOElb+V9wdQ8CqprghgQREiK6VPM/50S7dCtafY=";
```
for sri hash use hash
