From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Tue, 05 May 2026 07:26:42 +0000
Message-ID: <514964.c4377291672@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4377291672
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 @abathur besides a revert, we could also apply [this upstream commit](https://github.com/file/file/commit/c54605718190ad8fe9c25cb475f1f32ca7cd54f7) who according to https://github.com/ahupp/python-magic/issues/362 should resolve the Python-magic issue. It won't be too much to have 2 patches?
