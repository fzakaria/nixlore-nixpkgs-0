From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.26 -> 0.4.28
Date: Fri, 10 Oct 2025 23:15:18 +0000
Message-ID: <448537.c3392554530@nixpkgs.nixlore.dev>
In-Reply-To: <448537@nixpkgs.nixlore.dev>
References: <448537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448537#issuecomment-3392554530
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a bug in nlohmann_json and should be fixed in it by applying a patch to it and not locking a specific version in packages. The fix needed is also already merged Upstream https://github.com/nlohmann/json/pull/4736.
