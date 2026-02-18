From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flaresolverr: add systemd hardening
Date: Wed, 18 Feb 2026 11:03:51 +0000
Message-ID: <477925.c3920165434@nixpkgs.nixlore.dev>
In-Reply-To: <477925@nixpkgs.nixlore.dev>
References: <477925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477925#issuecomment-3920165434
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the tests fail actually,
```
Command: `nixpkgs-review pr 477925 --package nixosTests.flaresolverr`
Commit: `92eded4aeeb1d83764a05314ec58d9440c7663f2`

---
### `x86_64-linux`
<details>
  <summary>:x: 1 package failed to build:</summary>
  <ul>
    <li>nixosTests.flaresolverr</li>
  </ul>
</details>
```
