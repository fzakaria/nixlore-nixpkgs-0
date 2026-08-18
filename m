From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phanpy: init at 2026.08.08.e6a2887
Date: Tue, 18 Aug 2026 08:48:42 +0000
Message-ID: <553720.c5325838561@nixpkgs.nixlore.dev>
In-Reply-To: <553720@nixpkgs.nixlore.dev>
References: <553720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553720#issuecomment-5325838561
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why the source derivation does not resolve. In the immortal words of every engineer, "works on my machine".

I see `importNpmLock` is not used anywhere else inside nixpkgs; perhaps that is the issue.
