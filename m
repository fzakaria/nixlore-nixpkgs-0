From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: workaround for bug https://github.com/irods/irods/issues/8839
Date: Sat, 14 Mar 2026 01:53:16 +0000
Message-ID: <487583.c4059137825@nixpkgs.nixlore.dev>
In-Reply-To: <487583@nixpkgs.nixlore.dev>
References: <487583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487583#issuecomment-4059137825
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we backport https://github.com/irods/irods/commit/851b8c0adc707f2820b027a75c90f999e5f43b7c instead (with `fetchpatch` or a manual backport `.patch`), or is there too much drift between the versions to do so?
