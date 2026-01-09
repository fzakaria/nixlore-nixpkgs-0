From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: reformat longDescriptions, adjust some wording
Date: Fri, 09 Jan 2026 17:34:38 +0000
Message-ID: <478464.c3729918720@nixpkgs.nixlore.dev>
In-Reply-To: <478464@nixpkgs.nixlore.dev>
References: <478464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478464#issuecomment-3729918720
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why, but we're seeing:

Changed packages (9)
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss

I would've expected the `trim` + `replaceString "\n" " "` to have avoided any rebuilds.
