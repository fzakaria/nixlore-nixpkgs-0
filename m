From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: patch to fix CVE-2026-32146
Date: Mon, 13 Apr 2026 13:51:13 +0000
Message-ID: <509416.c4236887417@nixpkgs.nixlore.dev>
In-Reply-To: <509416@nixpkgs.nixlore.dev>
References: <509416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509416#issuecomment-4236887417
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should either backport to the latest release (my preference) or apply this path. yes, it's worth doing one of them before 25.11 goes out of support as this is a security fix.

@PhilTaken or @llakala do either of you have input on this?
