From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] models-dev: 0-unstable-2026-01-24 -> 0-unstable-2026-01-30
Date: Sat, 31 Jan 2026 19:09:24 +0000
Message-ID: <485371.c3829092741@nixpkgs.nixlore.dev>
In-Reply-To: <485371@nixpkgs.nixlore.dev>
References: <485371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485371#issuecomment-3829092741
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I had this as well. ~~It seems that opencode tries to fetch `api.json` from models.dev even though we set `MODELS_DEV_API_JSON`. However, the build should succeed and the binary should be ok. Isn't that the case for you?~~

Edit: What probably happens is that when generating the shell completions opencode tries to fetch from models.dev and fails due to the sandbox. We probably can mitigate this error message by setting `OPENCODE_MODELS_URL`.
