From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Mon, 09 Feb 2026 17:09:17 +0000
Message-ID: <488750.rc2783638870@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2783638870
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix

and you'll need to regenerate the hash
```suggestion
    hash = "";
```
(do not commit empty string, `git commit --amend` instead and push the end result)
