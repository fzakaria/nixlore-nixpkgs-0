From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Thu, 12 Feb 2026 11:13:27 +0000
Message-ID: <480935.rc2798276434@nixpkgs.nixlore.dev>
In-Reply-To: <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev> <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#discussion_r2798276434
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix

```suggestion
    tag = "v${version}";
```

Using `tag` is probably the better option here.
