From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 12:09:46 +0000
Message-ID: <451927.rc2428924552@nixpkgs.nixlore.dev>
In-Reply-To: <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2428924552
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

And I'm not sure whether we should remove the `tmpconfig.yml` after it's used.
