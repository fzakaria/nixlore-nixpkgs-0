From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Sat, 10 Jan 2026 10:27:55 +0000
Message-ID: <473587.c3732359055@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3732359055
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this problem is fixed when using `fetcherVersion = 3`, at least it works for `home-assistant-custom-lovelace-modules.custom-sidebar` which also failed with a broken symlink error.
It's still broken with `fetcherVersion = 2`, so it seems like the zstd compression just masks broken symlinks.
