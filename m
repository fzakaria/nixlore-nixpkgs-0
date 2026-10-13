From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] gleam: 1.18.1-> 1.19.2
Date: Tue, 13 Oct 2026 19:14:19 +0000
Message-ID: <573704.c6153217783@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704#issuecomment-6153217783
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think is fixed on master with https://github.com/NixOS/nixpkgs/commit/5b4742e823054dbfa66d3cc5ac67d6048eb12b48 . I'll prepare a backport of that rather than reverting this security fix.

Yes, 1.98 is probably broke on 26.05 for darwin. It was only backported for Chromium which is Linux only.
