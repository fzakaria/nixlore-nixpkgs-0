From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: switch to buildNpmPackage
Date: Sun, 22 Feb 2026 20:01:51 +0000
Message-ID: <493097.c3941619262@nixpkgs.nixlore.dev>
In-Reply-To: <493097@nixpkgs.nixlore.dev>
References: <493097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493097#issuecomment-3941619262
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are incompatibilities with the npm deps fetcher with `__structuredAttrs` at the moment, so let's not worry about that for now. Once they get resolved, then it will probably get enabled on all `buildNpmPackage`-using packages anyways, so no need to manually set it here.

Changes otherwise lgtm.
