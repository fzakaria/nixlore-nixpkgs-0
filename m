From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Sun, 14 Sep 2025 14:02:28 +0000
Message-ID: <436966.c3289570158@nixpkgs.nixlore.dev>
In-Reply-To: <436966@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#issuecomment-3289570158
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 🚦 Logs are provided via dmesg, timestamps may not be accurate over multiple cycles

It looks like cysystemd is not being used, as otherwise it would be shown here as the log source. I get the same message when testing this PR on my laptop. I'm not sure why, but maybe it requires cysystemd 2.x? Unfortunately the amd-debug-tools pyproject.toml does not specify versions. I tried running with `--tool-debug` and it didn't give me anything useful about the reason.

It looks like there is duplication between this and #418446. It would be great to get one of these merged as these tools are very useful.
