From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivliostyle: prune deps before install
Date: Fri, 23 Oct 2026 05:45:22 +0000
Message-ID: <577655.rc4356525289@nixpkgs.nixlore.dev>
In-Reply-To: <577655.patch.9f599db8ea11@nixpkgs.nixlore.dev>
References: <577655@nixpkgs.nixlore.dev> <577655.patch.9f599db8ea11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577655#discussion_r4356525289
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix

```suggestion
   chmod +x $out/lib/dist/cli.js
   patchShebangs $out/lib/dist/cli.js
```

Unrelated to this PR but I found, `$out/usr/lib/dist/cli.js` doesn't exist.
