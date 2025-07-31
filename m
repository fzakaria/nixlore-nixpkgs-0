From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Thu, 31 Jul 2025 18:02:31 +0000
Message-ID: <428442.c3140884170@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3140884170
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir can you try to build on Darwin? I'm running into errors on `TestProtocolQEMU` and `TestProtocolUnixDgram` every time, and occasionally errors in `tsconsensus` (timeout at 600s/5min)
