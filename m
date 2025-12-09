From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Tue, 09 Dec 2025 20:43:46 +0000
Message-ID: <469384.c3634204247@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3634204247
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a very quick and dirty check with the binary which seemed to work fine; unfortunately I can't easily test the module on my current system because I'd need to rebuild a lot of stuff that is in your branch (since it's based on master) that hasn't hit unstable yet. However, just the binary seemed to work fine, I was able to use both single and multi user mount from the command line.

```shell
$ diod --version
version   1.1.0
buildopts +config+auth+multiuser
```
