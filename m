From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyLoad: Incomplete Fix for CVE-2026-33509 -storage_folder Bypass via Session Directory
Date: Mon, 01 Jun 2026 14:42:00 +0000
Message-ID: <526352.c4593651002@nixpkgs.nixlore.dev>
In-Reply-To: <526352@nixpkgs.nixlore.dev>
References: <526352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526352#issuecomment-4593651002
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, because if the package is gone on `master` and we're still getting matches for it, we're simply lagging behind `master`. Ignoring packages with `knownVulnerabilities` is indeed a different thing though.
