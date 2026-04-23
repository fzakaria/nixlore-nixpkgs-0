From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: 0.21.0 -> 0.32.0
Date: Thu, 23 Apr 2026 11:42:03 +0000
Message-ID: <505482.c4304069476@nixpkgs.nixlore.dev>
In-Reply-To: <505482@nixpkgs.nixlore.dev>
References: <505482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505482#issuecomment-4304069476
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the update to 0.30.0 it might be necessary to set `CLAUDE_CODE_EXECUTABLE`, because `claude-agent-acp` switched to downloading a native `claude-code` executable by default, which will not run on NixOS, see https://github.com/NixOS/nixpkgs/issues/510435#issuecomment-4299196739.
