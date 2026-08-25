From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron_43: applications missing system tray icon
Date: Tue, 25 Aug 2026 06:54:29 +0000
Message-ID: <556106.c5406661848@nixpkgs.nixlore.dev>
In-Reply-To: <556106@nixpkgs.nixlore.dev>
References: <556106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556106#issuecomment-5406661848
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking the linked upstream issue https://github.com/electron/electron/issues/52674 it's possible this is caused by a chromium bug https://issues.chromium.org/543471702 that reached nixpkgs with the last round of electron updates in https://github.com/NixOS/nixpkgs/pull/554656 (needs confirmation).
