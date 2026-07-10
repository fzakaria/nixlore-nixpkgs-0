From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.6.4-qt6 -> 1.7.6-qt6
Date: Fri, 10 Jul 2026 06:23:33 +0000
Message-ID: <539526.c4932591572@nixpkgs.nixlore.dev>
In-Reply-To: <539526@nixpkgs.nixlore.dev>
References: <539526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539526#issuecomment-4932591572
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 1.6.4 version presents the same issues
> I can now confirm that xbox live multiplayer doesn't work, at least the invite system

Thanks, that confirms the cursor issues are not regressions from this update.

I found that the package was using libcurl without WebSocket support and updated the PR to enable it. Could you retest Xbox Live invites with the latest revision?

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
