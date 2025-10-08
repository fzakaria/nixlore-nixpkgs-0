From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.46.99 -> 4.46.101
Date: Wed, 08 Oct 2025 12:09:36 +0000
Message-ID: <449817.c3381216767@nixpkgs.nixlore.dev>
In-Reply-To: <449817@nixpkgs.nixlore.dev>
References: <449817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449817#issuecomment-3381216767
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, Darwin only again? Why does the updater keep updating the Darwin only at first time?

Their API responds with a version that is lagging behind:
```
❯ curl -s 'https://slack.com/api/desktop.latestRelease?arch=x64&variant=deb'
{"ok":true,"version":"4.46.99","download_url":"https:\/\/downloads.slack-edge.com\/desktop-releases\/linux\/x64\/4.46.99\/slack-desktop-4.46.99-amd64.deb","platform":"linux","arch":"x64"}
```
