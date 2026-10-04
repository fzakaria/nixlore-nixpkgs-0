From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opentelemetry: 1.3.1 -> 1.4.2
Date: Sun, 04 Oct 2026 21:19:34 +0000
Message-ID: <542833.rc4179361039@nixpkgs.nixlore.dev>
In-Reply-To: <542833.patch.982cc7ad0da8@nixpkgs.nixlore.dev>
References: <542833@nixpkgs.nixlore.dev> <542833.patch.982cc7ad0da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542833#discussion_r4179361039
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/opentelemetry/default.nix b/pkgs/development/php-packages/opentelemetry/default.nix
> @@ -15,7 +15,7 @@ buildPecl rec {
>      owner = "open-telemetry";
>      repo = "opentelemetry-php-instrumentation";
>      rev = version;

```suggestion
    tag = version;
```
While we're at it.
