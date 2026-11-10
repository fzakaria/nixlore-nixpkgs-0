From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.18 -> 0.19
Date: Tue, 10 Nov 2026 12:07:32 +0000
Message-ID: <560095.c6766886631@nixpkgs.nixlore.dev>
In-Reply-To: <560095@nixpkgs.nixlore.dev>
References: <560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560095#issuecomment-6766886631
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's quite a bad memory leak in 0.19 when built with NDEBUG: https://github.com/json-c/json-c/pull/936 . This caused my sway to be at 15GB memory usage. We should probably ship this patch: https://github.com/json-c/json-c/commit/f291fa81c6f21d925ea771a8cca597f5886309cc
