From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Sat, 01 Aug 2026 12:40:44 +0000
Message-ID: <522364.c5151463944@nixpkgs.nixlore.dev>
In-Reply-To: <522364@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#issuecomment-5151463944
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something like: "Unpaid tier and Google One users: Gemini CLI will be replaced by Antigravity CLI "
> 
> (see https://geminicli.com/)

I like this one, the CI doesn't break anymore, as far as I can see the only package depending on gemini-cli is its vscode extension `gemini-cli-vscode-ide-companion`. BTW you might also want to add the same warning to the `gemini-cli-bin` package.
