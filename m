From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot-chat: 0.37.6 -> 0.37.9
Date: Thu, 12 Mar 2026 21:10:28 +0000
Message-ID: <497185.c4050122134@nixpkgs.nixlore.dev>
In-Reply-To: <497185@nixpkgs.nixlore.dev>
References: <497185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497185#issuecomment-4050122134
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test that the extension worked for you before merging?

I did not.

> Exactly like in the last update (#489906), VS Code reports to me that this version of the extension is not compatible with the version of VS Code that is currently packaged (1.111.0). The error message is "This extension is using the API proposal 'chatParticipantPrivate' that is not compatible with the current version of VS Code."

Didn't expect vscode plugins to have compatibility issues...

> EDIT: I tried reverting the update and downgrading to 0.37.6, and it's still showing as incompatible with VS Code 1.111.0. On the other hand, reverting VS Code to version 1.109.5 did solve the compatibility issue 🤷

That sounds unfortunate, do we have means to check the version of vscode it's compatible with without actually installing it?
