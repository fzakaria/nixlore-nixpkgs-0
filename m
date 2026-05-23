From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: remove llfuse dependency; python313Packages.llfuse: drop
Date: Sat, 23 May 2026 23:01:30 +0000
Message-ID: <522185.c4526753774@nixpkgs.nixlore.dev>
In-Reply-To: <522185@nixpkgs.nixlore.dev>
References: <522185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522185#issuecomment-4526753774
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It breaks `borg mount` for people on macOS.

Ok, I made a revert here: https://github.com/NixOS/nixpkgs/pull/523480
