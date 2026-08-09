From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpmBuildHook: Unreadable logs when building across multiple workspaces
Date: Sun, 09 Aug 2026 18:17:19 +0000
Message-ID: <550764.c5233056309@nixpkgs.nixlore.dev>
In-Reply-To: <550764@nixpkgs.nixlore.dev>
References: <550764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550764#issuecomment-5233056309
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah I agree `pnpmFlags` should be passed to pnpm and not the build script. I'll put up a PR for that. 

Do you think if workspaces is non-empty we should just pass `--stream`? If the output is messed up without it then it make sense to I think.
