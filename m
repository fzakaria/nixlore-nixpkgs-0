From: "volker-schukai" <volker-schukai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Sat, 20 Sep 2025 11:51:48 +0000
Message-ID: <437839.c3314924371@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3314924371
X-GitHub-Login: volker-schukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the error too. The funny thing is, it seems to be related to the project. I started aider in a project where no aider had been executed yet and didn't get any errors. It also works in a project where I executed it and there are already .aider files. I have two projects where it doesn't work. But I haven't been able to figure out yet which configuration in the project is causing the problem.
```
Traceback (most recent call last):
  File "/nix/store/lc0ycmj1nqlq0byqqli5s9dq3gy9czw0-aider-chat-playwright-browser-help-bedrock-0.86.1/bin/.aider-wrapped", line 6, in <module>
    from aider.main import main
  File "/nix/store/lc0ycmj1nqlq0byqqli5s9dq3gy9czw0-aider-chat-playwright-browser-help-bedrock-0.86.1/lib/python3.12/site-packages/aider/main.py", line 21, in <module>
    from aider import __version__, models, urls, utils
  File "/nix/store/lc0ycmj1nqlq0byqqli5s9dq3gy9czw0-aider-chat-playwright-browser-help-bedrock-0.86.1/lib/python3.12/site-packages/aider/models.py", line 17, in <module>
    from PIL import Image
  File "/nix/store/xxyix63xkfs3xsm3nrvs7z4xzijmqryc-python3.11-pillow-10.3.0/lib/python3.11/site-packages/PIL/Image.py", line 88, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/xxyix63xkfs3xsm3nrvs7z4xzijmqryc-python3.11-pillow-10.3.0/lib/python3.11/site-packages/PIL/__init__.py)
```NixOS 25.05 (Warbler
aider 0.86.1
