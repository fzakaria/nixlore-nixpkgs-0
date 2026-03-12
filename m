From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Thu, 12 Mar 2026 17:59:21 +0000
Message-ID: <490230.c4048820023@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#issuecomment-4048820023
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I configure the browser via env in home-manager](https://github.com/maxhbr/myconfig/blob/33b938cfe8419b99c3f044b8c5dda060530f7076/modules/myconfig.ai/skill.playwright-cli.nix#L76-L77):

```
  74 │           home.sessionVariables = {
  76 │             PLAYWRIGHT_MCP_BROWSER = browserName;
  77 │             PLAYWRIGHT_MCP_EXECUTABLE_PATH = executablePath;
  79 │           };
```

Using `wrapProgram` makes that env variable unusable for others to set different executables.
