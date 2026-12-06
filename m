From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Sun, 06 Dec 2026 18:20:11 +0000
Message-ID: <589626.rc4818118899@nixpkgs.nixlore.dev>
In-Reply-To: <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev> <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#discussion_r4818118899
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix

```suggestion
```
This is only needed if we're not using a tag. Since we are, and the version number is pulled from the `VERSION` file at root of the upstream repo, we don't need this.
