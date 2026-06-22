From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Mon, 22 Jun 2026 11:54:01 +0000
Message-ID: <486632.c4767962173@nixpkgs.nixlore.dev>
In-Reply-To: <486632@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#issuecomment-4767962173
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the documentation the build process may need an authentication step https://github.com/MorpheApp/morphe-cli/blob/main/docs/2_building.md How should I proceed?

I don't think this is necessary. This is likely due to GitHub rate limit.

I'm no Gradle expert. But building Gradle app from source is complicated because of Gradle's dynamic dependency management without lock file. The [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#gradle) says to use `mitmCache` with generate a lock file (`deps.json`). Here is an example: [velocity package](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ve/velocity).
