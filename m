From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zed-editor_0.207.4_=E2=86=92_0.208.4?=
Date: Wed, 15 Oct 2025 19:34:10 +0000
Message-ID: <452326.c3407971993@nixpkgs.nixlore.dev>
In-Reply-To: <452326@nixpkgs.nixlore.dev>
References: <452326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452326#issuecomment-3407971993
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check out this on how to run the update script: https://github.com/NixOS/nixpkgs/tree/master/pkgs#how-are-update-scripts-executed

Prior to this you need to clone the nixpkgs repository and create a new branch on your own fork.

From there, if it passes and builds correctly, you'd create an update commit with a description according to our conventions, i.e.:

```
zed-editor 0.207.4 → 0.208.4

https://github.com/zed-industries/zed/releases/tag/v0.208.4
```

And then you can create a PR against nixpkgs master.
