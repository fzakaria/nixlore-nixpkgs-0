From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy: fix builds on `aarch64-darwin`
Date: Sun, 30 Aug 2026 14:13:53 +0000
Message-ID: <557801.c5469191325@nixpkgs.nixlore.dev>
In-Reply-To: <557801@nixpkgs.nixlore.dev>
References: <557801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557801#issuecomment-5469191325
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How have you find out about `angle` ? I am curious to know.

it was the logs and few greps (_egl_backend -> cpython modules -> setup.py_)

```
kivy/graphics/egl_backend/egl_angle.c:49:10: fatal error: 'Python.h' file not found
...
kivy/core/video/video_avfoundation.cpp:67:10: fatal error: 'Python.h' file not found
...
kivy/graphics/egl_backend/egl_angle_metal.cpp:54:10: fatal error: 'Python.h' file not found
```
