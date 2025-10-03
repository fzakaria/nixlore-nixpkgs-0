From: "ben-krieger" <ben-krieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Fri, 03 Oct 2025 05:04:45 +0000
Message-ID: <448102.rc2400794367@nixpkgs.nixlore.dev>
In-Reply-To: <448102.patch.8a2567e9a077@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev> <448102.patch.8a2567e9a077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#discussion_r2400794367
X-GitHub-Login: ben-krieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix

```suggestion
      # sync-server uses package.json to determine version info
      cp ./packages/sync-server/package.json $out/lib/actual/packages/sync-server
    # sync-server uses package.json to determine path to web ui.
```

I tested this change and now "Server version" is correct on the settings page.
