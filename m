From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:14:55 +0000
Message-ID: <434461.rc2630629720@nixpkgs.nixlore.dev>
In-Reply-To: <434461.patch.6efd19704d83@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.patch.6efd19704d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630629720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix

No need for the empty list, also the comment seems to be out of place:


```suggestion
  # Disable failing aiohttp tests on Darwin due to permission errors when binding to localhost
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
