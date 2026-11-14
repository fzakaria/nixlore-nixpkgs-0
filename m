From: "ssalggnikool" <ssalggnikool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: fix darwin build
Date: Sat, 14 Nov 2026 23:25:25 +0000
Message-ID: <588389.c6885861575@nixpkgs.nixlore.dev>
In-Reply-To: <588389@nixpkgs.nixlore.dev>
References: <588389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588389#issuecomment-6885861575
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why would it need re-plistbuddy, plistbuddy is a system binary on macos and will always be there

also this would make it import re-plistbuddy on linux, plistbuddy is not needed at all on linux
