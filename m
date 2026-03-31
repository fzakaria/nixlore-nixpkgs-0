From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: init at 3.6.1
Date: Tue, 31 Mar 2026 13:09:39 +0000
Message-ID: <503233.c4162534832@nixpkgs.nixlore.dev>
In-Reply-To: <503233@nixpkgs.nixlore.dev>
References: <503233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503233#issuecomment-4162534832
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should build the bundled aria2, but otherwise seems fine.

The only real change to aria2 here is probably bumping the max connections from 16 to 128. Since Tauri outputs a .app bundle on macOS, using the upstream static binary seems like the right move. Also, I’m not familiar with macOS and don’t have a device to test on, so I’m not sure how to go about replacing it.
