From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jjui: jujutsu 0.36.0 is required for jjui 0.9.10, but stable provides only 0.35.0
Date: Fri, 30 Jan 2026 19:23:55 +0000
Message-ID: <485249.c3825335082@nixpkgs.nixlore.dev>
In-Reply-To: <485249@nixpkgs.nixlore.dev>
References: <485249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485249#issuecomment-3825335082
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the tests were actually run in nixpkgs and didn't detect the issue, maybe contact upstream to test this behavior ?

I believe that the jjui tests do not need jujutsu. Do you suggest adding jujutsu as a test-dependency? But this would contradict the first part of your comment.

Could you clarify how jjui should test for the right jujutsu version without adding it as a dependency?
