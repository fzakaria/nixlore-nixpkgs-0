From: "dimkauzh" <dimkauzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sh (march)
Date: Sat, 18 Jul 2026 08:49:17 +0000
Message-ID: <451983.c5010642638@nixpkgs.nixlore.dev>
In-Reply-To: <451983@nixpkgs.nixlore.dev>
References: <451983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451983#issuecomment-5010642638
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this issue is related to `python312Packages.sh`, as that fails, while `python3Packages.sh` (which runs on python314), works fine
