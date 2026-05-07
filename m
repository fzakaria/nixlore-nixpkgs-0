From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test disk timeout, kernel panic
Date: Thu, 07 May 2026 03:06:21 +0000
Message-ID: <514181.c4393885440@nixpkgs.nixlore.dev>
In-Reply-To: <514181@nixpkgs.nixlore.dev>
References: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181#issuecomment-4393885440
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The use case is that the NixOS tests don't run reliably on GitLab's CI runners.

That sounds like unrelated stuff though, right? This particular issue is about the disk timeout problem, which is resolved by not disabling udev (and NixOS should change that option so that it isn't so broken and inaccurate). If you're having other buggy behavior with NixOS then of course opening additional issues with details about those problems would be very welcome.
