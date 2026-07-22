From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.opencv: drop opencv override
Date: Wed, 22 Jul 2026 00:14:24 +0000
Message-ID: <544343.c5040381977@nixpkgs.nixlore.dev>
In-Reply-To: <544343@nixpkgs.nixlore.dev>
References: <544343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544343#issuecomment-5040381977
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazingly I think it still does need gtk2. Running this live face survey example (https://github.com/ropensci/opencv#live-face-survey) gives:

```
Error: OpenCV(4.13.0) /build/source/modules/highgui/src/window.cpp:1284: error: (-2:Unspecified error) The function is not implemented.
 Rebuild the library with Windows, GTK+ 2.x or Cocoa support. If you are on Ubuntu or Debian, install libgtk2.0-dev and pkg-config, 
then re-run cmake or configure script in function 'cvNamedWindow'
```
