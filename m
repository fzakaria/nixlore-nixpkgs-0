From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamedig: init at 5.3.3-unstable-2026-11-16
Date: Tue, 06 Oct 2026 09:34:40 +0000
Message-ID: <467867.rc4193716070@nixpkgs.nixlore.dev>
In-Reply-To: <467867.patch.8020e663a509@nixpkgs.nixlore.dev>
References: <467867@nixpkgs.nixlore.dev> <467867.patch.8020e663a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467867#discussion_r4193716070
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamedig/package.nix b/pkgs/by-name/ga/gamedig/package.nix

```suggestion
  version = "5.3.3-unstable-2026-05-26";
```
The version string needs to start with a digit per <https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning>, and based on the changelog, the most recent release prior to the commit we're building at is v5.3.3.
