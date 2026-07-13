From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add optional BrlAPI support
Date: Mon, 13 Jul 2026 14:17:48 +0000
Message-ID: <541371.c4958933660@nixpkgs.nixlore.dev>
In-Reply-To: <541371@nixpkgs.nixlore.dev>
References: <541371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541371#issuecomment-4958933660
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning was simply to avoid changing the default behavior since I wasn't sure whether there were drawbacks to enabling BrlAPI by default.
If there are no known downsides and this is consistent with how other optional QEMU features are packaged in nixpkgs, I'm happy to update the PR to enable it by default.
