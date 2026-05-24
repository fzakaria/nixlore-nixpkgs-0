From: "ItsShamed" <ItsShamed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unofficial-homestuck-collection: mods' styles can't compile
Date: Sun, 24 May 2026 03:03:01 +0000
Message-ID: <522822.c4527228962@nixpkgs.nixlore.dev>
In-Reply-To: <522822@nixpkgs.nixlore.dev>
References: <522822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522822#issuecomment-4527228962
X-GitHub-Login: ItsShamed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it's a much more complex issue than I initially thought. For every Node dependency that needs `__dirname`, it is replaced with `remote('electron').remote` for some reason. This makes just replacing the dependency not enough to fix the issue.
