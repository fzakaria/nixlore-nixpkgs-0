From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-zj-58: 2018-02-2 -> 0-unstable-2019-04-28
Date: Fri, 17 Oct 2025 21:20:07 +0000
Message-ID: <452734.c3417270261@nixpkgs.nixlore.dev>
In-Reply-To: <452734@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734#issuecomment-3417270261
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the latest cmake update broke a large set of previously working packages and the derivation may require something along the lines:
> 
> ```
>   cmakeFlags = [
>     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
>   ];
> ```

- No, please follow the steps in #445447
