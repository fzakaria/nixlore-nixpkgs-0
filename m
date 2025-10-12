From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFD: `dontWrapPythonPrograms = true` for `buildPythonPackage` but not `buildPythonApplication` by default?
Date: Sun, 12 Oct 2025 23:42:37 +0000
Message-ID: <435069.c3395472111@nixpkgs.nixlore.dev>
In-Reply-To: <435069@nixpkgs.nixlore.dev>
References: <435069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435069#issuecomment-3395472111
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think not applying the wrapper results in all cross builds broken. For example, the patch mentioned above did break pkgsStatic.pytest.
