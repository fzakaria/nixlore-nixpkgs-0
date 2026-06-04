From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq: fails to start with "ReferenceError: regexpCode is not defined" (ajv typo introduced during build)
Date: Thu, 04 Jun 2026 17:38:22 +0000
Message-ID: <505694.c4624672851@nixpkgs.nixlore.dev>
In-Reply-To: <505694@nixpkgs.nixlore.dev>
References: <505694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505694#issuecomment-4624672851
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into it if I am able to reproduce this issue.

BTW to avoid having to rebuild logseq manually, you could pin an earlier revision of nixpkgs where electron_39 isn't marked insecure (pinning can be done via fetchTarball or via flakes, or whatever you'd like) and use that for logseq only. This avoids the hassle of rebuilding the package locally.
