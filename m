From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: update file path for 7.3
Date: Thu, 17 Sep 2026 17:09:15 +0000
Message-ID: <564283.c5718333450@nixpkgs.nixlore.dev>
In-Reply-To: <564283@nixpkgs.nixlore.dev>
References: <564283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564283#issuecomment-5718333450
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this didn't cause any known errors: do we even need to patch this?

Looks like the build system only invokes this script as an argument of `$(PERL)`, so the shebang patch doesn't currently do much. IMHO doesn't hurt to have it either, in case the build system drops the `$(PERL)`.
