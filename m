From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix webkit render and crash
Date: Thu, 25 Sep 2025 18:51:39 +0000
Message-ID: <446114.c3335532121@nixpkgs.nixlore.dev>
In-Reply-To: <446114@nixpkgs.nixlore.dev>
References: <446114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446114#issuecomment-3335532121
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue was noticed not only with nvidia, amd seems broken too

Please check other packages using webkitgtk 4.1. I don't believe this is tdesktop specific and I believe the fix shouldn't be tdesktop specific. Especially I believe it shouldn't disable hardware acceleration _for everyone_. Or you're going to break mini apps and games using WebGL.
