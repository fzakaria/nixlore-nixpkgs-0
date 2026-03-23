From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attyx: init at 0.2.47
Date: Mon, 23 Mar 2026 13:04:38 +0000
Message-ID: <495068.c4110460652@nixpkgs.nixlore.dev>
In-Reply-To: <495068@nixpkgs.nixlore.dev>
References: <495068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495068#issuecomment-4110460652
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Applied your suggestions - reordered args, sorted nativeBuildInputs/buildInputs alphabetically, and added changelog URL. Skipped versionCheckHook as attyx doesn't support `--version` and the version string doesn't appear in `--help` output either.
