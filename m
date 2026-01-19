From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 10:24:53 +0000
Message-ID: <481484.c3767572991@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3767572991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you need to do `settings = mkForce { }` to make sure sections are not duplicated?
