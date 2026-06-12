From: "unkn" <unkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Fri, 12 Jun 2026 16:57:37 +0000
Message-ID: <513195.c4693392854@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4693392854
X-GitHub-Login: unkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
orca-slicer.override {
  withNvidiaGLWorkaround = true;  # I have nvidia
  glew = (glew.override {
      enableEGL = false;
  });
}
```
seems to work for me
