From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 08:29:33 +0000
Message-ID: <518968.c4418835408@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968#issuecomment-4418835408
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this! According to the [docs](https://code.claude.com/docs/en/voice-dictation#requirements), both `alsa-utils` and `sox` would work if the native bindings fail. Should we include both or is there a preference for any of the two? I'm not too familiar with audio on Linux.
