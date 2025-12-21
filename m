From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 21 Dec 2025 14:45:44 +0000
Message-ID: <452082.rc2637869410@nixpkgs.nixlore.dev>
In-Reply-To: <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2637869410
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvrs/package.nix b/pkgs/by-name/nv/nvrs/package.nix

If you're OK with it.

```suggestion
    maintainers = with lib.maintainers; [
      adamperkowski
      mdaniels5757
    ];
```
