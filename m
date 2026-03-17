From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fceux{,-qt5}
Date: Tue, 17 Mar 2026 16:10:48 +0000
Message-ID: <500611.c4076170285@nixpkgs.nixlore.dev>
In-Reply-To: <500611@nixpkgs.nixlore.dev>
References: <500611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500611#issuecomment-4076170285
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some manual digging since the bisect took too long (staging). ~~This might be related to https://github.com/NixOS/nixpkgs/commit/2e8ac25bb23119e0be3ffef9de97ccc65f19da90 and https://github.com/NixOS/nixpkgs/pull/492959.~~ This is probably related to zlib.

Will continue to dig
