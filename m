From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Mon, 12 Jan 2026 01:36:06 +0000
Message-ID: <458377.c3736615460@nixpkgs.nixlore.dev>
In-Reply-To: <458377@nixpkgs.nixlore.dev>
References: <458377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458377#issuecomment-3736615460
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lucc, thanks for your work on packaging `better-adb-sync`!

I submitted a similar PR (https://github.com/NixOS/nixpkgs/pull/478934) just before finding yours. While packaging it, I discovered that the application requires `adb` to be in the `PATH` at runtime. My version adds a wrapper for `android-tools` to fix this, so the program can run correctly after installation.

To avoid duplicating efforts, perhaps we could consolidate on the new PR?

Since you also worked on this, would you be interested in being a maintainer? I would be happy to add you to the `maintainers` list in my PR.

Thanks again for your contribution
