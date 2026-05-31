From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: fix pnpmWorkspaces with multiple entries under __structuredAttrs
Date: Sun, 31 May 2026 20:41:50 +0000
Message-ID: <526492.c4588024882@nixpkgs.nixlore.dev>
In-Reply-To: <526492@nixpkgs.nixlore.dev>
References: <526492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526492#issuecomment-4588024882
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing packages only use a single `pnpmWorkspaces` entry, so nothing hits this in-tree yet. I ran into it in #453892 (now closed for unrelated reasons), which has three, so fixing it preemptively.
