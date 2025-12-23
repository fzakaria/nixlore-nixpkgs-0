From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add hicolor icon
Date: Tue, 23 Dec 2025 02:01:38 +0000
Message-ID: <473423.c3684774218@nixpkgs.nixlore.dev>
In-Reply-To: <473423@nixpkgs.nixlore.dev>
References: <473423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473423#issuecomment-3684774218
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assumption about 256x256 resolution appears to be problematic.

```
❯ file /tmp/Antigravity/resources/app/resources/linux/code.png
/tmp/Antigravity/resources/app/resources/linux/code.png:
PNG image data, 1024 x 1024, 8-bit/color RGBA, non-interlaced
```

I think it should dynamically determine the resolution of the file and organize it accordingly. Most robust, most future-proof, and most compatible.
