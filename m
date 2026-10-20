From: "ssalggnikool" <ssalggnikool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.7.1
Date: Tue, 20 Oct 2026 03:32:26 +0000
Message-ID: <554137.c6282693054@nixpkgs.nixlore.dev>
In-Reply-To: <554137@nixpkgs.nixlore.dev>
References: <554137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554137#issuecomment-6282693054
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably due to the EOF being improperly indented

thanks for pointing that out that was stupid of me

> i dont think hardcoding the executable path to plistbuddy is good practice

it's fine here, that path is constant since it won't change in any macOS version as it's a standard tool that ships with all versions, and this is only being ran on darwin so a reimplementation like `re-plistbuddy` of it isn't needed (also it isn't in `PATH` by default so the full path to `PlistBuddy` is needed)
