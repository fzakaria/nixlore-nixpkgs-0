From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Thu, 09 Apr 2026 00:34:01 +0000
Message-ID: <507480.c4210626522@nixpkgs.nixlore.dev>
In-Reply-To: <507480@nixpkgs.nixlore.dev>
References: <507480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507480#issuecomment-4210626522
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed the icon problem when I directly launch it using `result/bin/twine`. This is because the app does not use Electron's API to set the icon programmatically. However, your window manager can automatically set the window icon if you installed the desktop entry. Therefore, if you install this package as a system package so that it appears in your applications list in KDE, it will have the icon.
