From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 15 Jan 2026 09:06:53 +0000
Message-ID: <458071.c3753667726@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-3753667726
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed this issue again, and noticed in the logs:

```
shrinking /nix/store/pvh5hx8lwjsfb74cdfrp5533k9r8zmiv-bcachefs-tools-1.34.0/sbin/bcachefs
patchelf: open: Text file busy
```
