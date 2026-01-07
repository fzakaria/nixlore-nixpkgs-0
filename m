From: "whymusticode" <whymusticode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.anthropic.claude-code
Date: Wed, 07 Jan 2026 17:56:43 +0000
Message-ID: <472771.c3720064260@nixpkgs.nixlore.dev>
In-Reply-To: <472771@nixpkgs.nixlore.dev>
References: <472771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472771#issuecomment-3720064260
X-GitHub-Login: whymusticode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im using
```
  unstable = import <nixpkgs-unstable> { config.allowUnfree = true; };
unstable.vscode-extensions.anthropic.claude-code
```
for this now

edit: JK someone pushed claude-code 2.0.76 (with no update to the unstable extension) like yesterday braking IDE integration, but tbh I'm not using the extension for now
