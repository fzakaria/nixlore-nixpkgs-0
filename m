From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymupdf: 1.27.2.2 -> 1.27.2.3
Date: Thu, 07 May 2026 18:36:06 +0000
Message-ID: <514261.c4400026377@nixpkgs.nixlore.dev>
In-Reply-To: <514261@nixpkgs.nixlore.dev>
References: <514261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514261#issuecomment-4400026377
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason this is a draft?

@mkg20001 The build is failing with `pyproject_hooks._impl.BackendUnavailable: Cannot import 'setup'` and the usual options aren't fixing it. 

I had to put this on the back burner due to work.

If you'd like to open a fresh PR, I'm happy to close this one in favor of that.
