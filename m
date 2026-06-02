From: "LAK132" <LAK132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell: No modes
Date: Tue, 02 Jun 2026 09:13:14 +0000
Message-ID: <476684.c4600875109@nixpkgs.nixlore.dev>
In-Reply-To: <476684@nixpkgs.nixlore.dev>
References: <476684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476684#issuecomment-4600875109
X-GitHub-Login: LAK132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aspell filters` is seemingly giving the correct output, but `aspell modes` still seems to produce no output even with https://github.com/NixOS/nixpkgs/pull/521876 (via `(aspellWithDicts (d: [d.en d.en-computers]))`). `aspell -t` is giving `Error: Unknown mode: "tex".`.
