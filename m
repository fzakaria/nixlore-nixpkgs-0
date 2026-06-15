From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Mon, 15 Jun 2026 18:42:02 +0000
Message-ID: <491229.rc3415754298@nixpkgs.nixlore.dev>
In-Reply-To: <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3415754298
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -87,12 +120,23 @@ buildGoModule {
> [...]
> +
>    checkFlags =
>      let
>        skippedTests = [
>          "TestMultihostIndexSnapshots"
>          "TestRunCommand"
>          "TestSnapshot"
> +        "TestServeIndexGzip" # e2e test requires networking

I don't see this test failing on 1.13.0
