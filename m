From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.4 -> 0.5.5
Date: Sun, 15 Feb 2026 22:12:54 +0000
Message-ID: <490830.c3905278017@nixpkgs.nixlore.dev>
In-Reply-To: <490830@nixpkgs.nixlore.dev>
References: <490830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490830#issuecomment-3905278017
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talking to continuwuity maintainers on Matrix: because of the new OOBE the first admin user should always be created either with a `--execute` on first run, or by registering using a one-time registration token in the logs, and having an open-registration server or a set registration token does not matter. Doing this on v0.5.5 however makes continuwuity panic, so upstream will probably re-tag 0.5.5, so force-push incoming I guess...
