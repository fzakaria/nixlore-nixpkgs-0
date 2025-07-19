From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jitsi-meet_1.0.8043_=E2=86=92_1.0.8726?=
Date: Sat, 19 Jul 2025 00:10:12 +0000
Message-ID: <426514.c3091289905@nixpkgs.nixlore.dev>
In-Reply-To: <426514@nixpkgs.nixlore.dev>
References: <426514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426514#issuecomment-3091289905
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't think that's a stable release version yet. All the update script finds is [8648](https://download.jitsi.org/stable/jitsi-meet-web_1.0.8648-1_all.deb), which seems correct to me as the actual URL it scrapes is https://download.jitsi.org/stable/.

Might also be helpful to package from github, and run the `npm install` and `webpack` ourselves. Doing that now.
