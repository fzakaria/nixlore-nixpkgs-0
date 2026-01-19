From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Mon, 19 Jan 2026 12:58:37 +0000
Message-ID: <465521.rc2704680757@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2704680757
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
```

`rev` might match branch names. I recommend using `tag`
