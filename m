From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: fix build
Date: Fri, 17 Jul 2026 06:58:33 +0000
Message-ID: <541942.c4999924895@nixpkgs.nixlore.dev>
In-Reply-To: <541942@nixpkgs.nixlore.dev>
References: <541942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541942#issuecomment-4999924895
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. I've updated this PR to avoid calling `wrapGAppsHook` directly. Since `symlinkJoin` does not run the regular fixup phases, it now wraps `ModrinthApp` explicitly in `postBuild` using `gappsWrapperArgs`.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
