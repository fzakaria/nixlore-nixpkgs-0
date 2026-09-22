From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Tue, 22 Sep 2026 12:42:27 +0000
Message-ID: <562912.rc4071703947@nixpkgs.nixlore.dev>
In-Reply-To: <562912.rc4034663427@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.rc4034663427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4071703947
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reminders.js b/ci/github-script/reminders.js
> @@ -0,0 +1,156 @@
> [...]
> +/**
> + * Translates a glob pattern into a regular expression matching paths.
> + *
> + * `*` matches a path segment,
> + * `**` across segments.
> + *
> + * @param {string} pattern
> + */

Dropped. We can write the regex as pattern directly.
