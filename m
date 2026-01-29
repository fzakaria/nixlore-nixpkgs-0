From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Thu, 29 Jan 2026 11:10:36 +0000
Message-ID: <485007.r3721994303@nixpkgs.nixlore.dev>
In-Reply-To: <485007@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#pullrequestreview-3721994303
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange @networkException I removed the unused conditionals in the chromium expr in a way which shouldn't cause rebuilds. Let me know if you want this done in any other way.

Thanks, I left two review comments with diffs. If you feel like the bigger diff of the two is out of scope, feel free to ignore it.

PS: 621fd7fd54ad8d17b3d85b3d8df5c066b44e97cd will cause the automatic backport to fail because #470830 has not been backported to `release-25.11`. Thankfully, it's a trivial merge-conflict to solve :)
