From: "GIP2000" <GIP2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Tue, 01 Sep 2026 20:17:42 +0000
Message-ID: <558890.c5499861281@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#issuecomment-5499861281
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` seems to have a number of failures due to outdated typescript projects. will re evaluate
```
--------- Report for 'x86_64-linux' ---------
15 packages failed to build:
ags_1 convertx decibels github-desktop gnome-weather imgbrd-grabber kdePackages.karousel mcp-server-filesystem mcp-server-memory mcp-server-sequential-thinking mqtt-explorer opcua-commander vscode-css-languageserver vscode-json-languageserver weylus

17 packages built:
adw-bluetooth angular-language-server authentik autobrr element-desktop gnomeExtensions.pop-shell haskellPackages.aeson-typescript haskellPackages.servant-typescript ignition ironcalc mediaharbor qui spectral-language-server surrealist typescript typescript-language-server ycmd
``` 

@kachick since you were maintaing these packages before, and I'm new to contributing could you give me some guidance on how to proceede. we could add a typescript_5 input and make all these packages use that? or is there a better way to do it?
