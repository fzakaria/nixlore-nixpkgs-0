From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Fri, 22 Aug 2025 19:36:45 +0000
Message-ID: <432183.c3215414374@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3215414374
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notifications are done through Electron[^1], so I think this is a separate issue.  I think electron-builder must be doing something to make these show up properly, and we would need to patch the `Notification` (constructor) calls to address this.  I say this is out of scope for this PR.

[^1]: https://www.electronjs.org/docs/latest/api/notification
