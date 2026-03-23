From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lichess-external-engine: init at a6ef15a
Date: Mon, 23 Mar 2026 03:15:40 +0000
Message-ID: <487931.rc2972634075@nixpkgs.nixlore.dev>
In-Reply-To: <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev> <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931#discussion_r2972634075
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix

This fetches an invalid tag, but you probably had the hash cached. Let also update the later to SRI

```suggestion
    rev = "a6ef15a8e395eb609535857aabf18837ea7696cf";
    hash = "sha256-kelpSM7pfeIOXYOug/YkAgULYMyeDhm1fJX5v1n+vKE=";
```
