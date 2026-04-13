From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 13 Apr 2026 06:32:11 +0000
Message-ID: <509450.c4234310683@nixpkgs.nixlore.dev>
In-Reply-To: <509450@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#issuecomment-4234310683
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the future tooling for managing migration will almost certainly want access to those docstrings describing how to migrate

Good shout. I want to keep `system.moduleStateVersions` relatively clean so that even without sophisticated tooling, you could do an eyeball diff on it. But the commits I just pushed should make it so that a tool could use the attrnames in `moduleStateVersions` to find the corresponding option and then consume its `migrations` attribute.
