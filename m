From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-openjdk-updater: ignore new lint failure
Date: Fri, 14 Aug 2026 06:00:36 +0000
Message-ID: <552513.r4934406419@nixpkgs.nixlore.dev>
In-Reply-To: <552513@nixpkgs.nixlore.dev>
References: <552513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552513#pullrequestreview-4934406419
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`ALL` may have been a bad idea here, perhaps this should be adjusted to avoid future whack‐a‐moles…

@NixOS/java Perhaps it’d make sense for the Java team to co‐maintain or take over this package, since it was a bit of a one‐off for me? I don’t expect it should require much maintenance in the foreseeable future, other than apparently disabling new lints.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
