From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/gitea: lots of clean up, reduce resource usage a lot
Date: Mon, 24 Aug 2026 18:56:34 +0000
Message-ID: <556119.c5399891318@nixpkgs.nixlore.dev>
In-Reply-To: <556119@nixpkgs.nixlore.dev>
References: <556119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556119#issuecomment-5399891318
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test passes but logs show this:
```
server # [   22.883337] systemd[1]: gitea-runner-test.service: Failed to load environment files: No such file or directory
server # [   22.885597] systemd[1]: gitea-runner-test.service: Failed to spawn 'start-pre' task: No such file or directory
server # [   22.889624] systemd[1]: gitea-runner-test.service: Failed with result 'resources'.
server # [   22.893705] systemd[1]: Failed to start Gitea Actions Runner.
```
