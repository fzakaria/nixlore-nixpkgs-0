From: "AlephCasara" <AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Fri, 14 Aug 2026 01:24:51 +0000
Message-ID: <552467.c5288334093@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467#issuecomment-5288334093
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — that makes sense. The lockfile is generated here because this packages the official rc.6 npm artifact, which doesn't include a package-lock.json, rather than claiming a corresponding source revision.

I see that buildNpmPackage propagates patches to fetchNpmDeps, but in this case there isn't an upstream lockfile to patch. Is that the pattern you had in mind, or is there another existing package I should use as the reference?
