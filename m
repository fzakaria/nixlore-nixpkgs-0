From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: fix build
Date: Fri, 17 Jul 2026 19:57:16 +0000
Message-ID: <542808.c5006994227@nixpkgs.nixlore.dev>
In-Reply-To: <542808@nixpkgs.nixlore.dev>
References: <542808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542808#issuecomment-5006994227
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

symlinkJoin does not run the regular phases here, so preFixup doesn't run. The build will then turn green, but it will remain unwrapped. On release-26.05, the working wrapper would be replaced.
