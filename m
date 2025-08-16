From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: fix the build with `sandbox = true`
Date: Sat, 16 Aug 2025 04:32:34 +0000
Message-ID: <431236.c3193376464@nixpkgs.nixlore.dev>
In-Reply-To: <431236@nixpkgs.nixlore.dev>
References: <431236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431236#issuecomment-3193376464
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it *does* actually change plist contents. The `CommitHash`, `BuildNumber`, `CFBundleVersion`, and `CFBundleShortVersionString` fields in the applications `Info.plist` are now single-quoted even within the XML `<string>` tags
