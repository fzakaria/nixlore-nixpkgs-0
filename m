From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkpeak: init at 0-unstable-2026-01-12
Date: Tue, 05 May 2026 09:03:02 +0000
Message-ID: <513712.c4377869181@nixpkgs.nixlore.dev>
In-Reply-To: <513712@nixpkgs.nixlore.dev>
References: <513712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513712#issuecomment-4377869181
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some additional issues:

- <https://github.com/NixOS/nixpkgs/actions/runs/25366419995/job/74378375650>: Please change your PR's title to `vkpeak: init at 0-unstable-2026-01-12`.
- Syntax error caused by `maintainers = with lib.maintainers [ moeleak ];`: My bad, I forgot to add a semicolon. It should be `maintainers = with lib.maintainers; [ moeleak ];`
- <https://github.com/NixOS/nixpkgs/actions/runs/25366419995/job/74378375670>: Formatting issue. Maybe it was caused by the above syntax error. Anyway, you may run formatter on your file. (`nix run nixpkgs#nixfmt <path/to/your/package.nix>`)

I found that there are two commits included in this PR now. It would be better to just amend the original commit in your local repository and then force-push it.
