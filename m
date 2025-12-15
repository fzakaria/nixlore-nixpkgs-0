From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.47.59 -> 4.47.69 for linux, -> 4.47.72 for darwin
Date: Mon, 15 Dec 2025 12:44:04 +0000
Message-ID: <470910.r3577982349@nixpkgs.nixlore.dev>
In-Reply-To: <470910@nixpkgs.nixlore.dev>
References: <470910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470910#pullrequestreview-3577982349
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's keep darwin and linux versions in sync, please. The new linux version might not yet be visible with:
```
curl -s 'https://slack.com/api/desktop.latestRelease?arch=x64&variant=deb'
```
But download works with:
```
curl -O https://downloads.slack-edge.com/desktop-releases/linux/x64/4.47.72/slack-desktop-4.47.72-amd64.deb
```
