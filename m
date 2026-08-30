From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sm64ap: init at 0-unstable-2026-07-27
Date: Sun, 30 Aug 2026 00:28:57 +0000
Message-ID: <557853.c5465751275@nixpkgs.nixlore.dev>
In-Reply-To: <557853@nixpkgs.nixlore.dev>
References: <557853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557853#issuecomment-5465751275
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linting test fails, because `strictDeps` and `__structuredAttrs` aren't set (defaulting to false).
I can set them to true, but the package fails to build with `strictDeps` being enabled.

Update: Instead of submodules, the package uses system libraries now. I added the missing libraries as packages here and created patches to support these libraries. The tests are passing now.
