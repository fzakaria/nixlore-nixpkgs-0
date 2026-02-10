From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.0.1 -> 2.0.2
Date: Tue, 10 Feb 2026 12:27:28 +0000
Message-ID: <485334.c3877290278@nixpkgs.nixlore.dev>
In-Reply-To: <485334@nixpkgs.nixlore.dev>
References: <485334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485334#issuecomment-3877290278
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if that's a real problem or just my config but I disabled `"test_find_latest_session_skips_empty_messages_file"` which was taking > 20mn

Sometimes tests can hang. In this case, restarting the build should be enough.
(Also, why didn't you get a cache hit for this package?)
