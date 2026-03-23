From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 12:23:58 +0000
Message-ID: <498935.c4110231738@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4110231738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reducing the PR's scope. Note that it'd be slightly more correct to make the prefix of the PR's commit's be: `write{TextFile,CBin}: use structuredAttrs instead of passAsFile`. If you want to be even more accurate, I think it'd be better to split that to 2 commits one per `write{TextFile,CBin}`. It'd allow for easier bisecting in case something breaks - especially relevant when you commit to `staging`.
