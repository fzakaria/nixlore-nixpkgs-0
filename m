From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window content is black on startup
Date: Sun, 01 Nov 2026 22:25:33 +0000
Message-ID: <581876.c6564795196@nixpkgs.nixlore.dev>
In-Reply-To: <581876@nixpkgs.nixlore.dev>
References: <581876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581876#issuecomment-6564795196
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@w-lfchen I had repeated problems with Wayland 1-2 years ago and AFAIR had to disable gpu acceleration. In the past three months I had to fix `StartupWMClass` in the desktop file twice (a few weeks apart) because the application logo was not properly displayed. Now the error in this issue. I might have forgotten something. It just seems to be brittle. I don't remember having to manually fix things that often for any other application.
