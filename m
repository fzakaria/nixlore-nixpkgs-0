From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Fri, 01 May 2026 00:44:00 +0000
Message-ID: <442017.c4357136296@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-4357136296
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `noExecuteCMake` functionality that is currently inside PR #512469 could allow us to test `cmake/setup-hook.sh` without lengthy rebuilding and help prevent Bash scripting issues like https://github.com/NixOS/nixpkgs/pull/442017#pullrequestreview-4209163811

Do you think I should pull it here? Or should I write the tests there and we can discuss about the interface design (alternative name for `noExecuteCMake`, etc.) after merging this cmakeEntries PR?
