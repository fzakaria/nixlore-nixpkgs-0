From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.4.7 -> 4.4.8
Date: Thu, 17 Jul 2025 07:20:53 +0000
Message-ID: <425965.c3082906514@nixpkgs.nixlore.dev>
In-Reply-To: <425965@nixpkgs.nixlore.dev>
References: <425965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425965#issuecomment-3082906514
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `wireshark` aborts with message ` ** (wireshark:6784) 08:57:32.753242 [GUI ERROR] -- Cannot mix incompatible Qt library (6.9.0) with this library (6.9.1)`
> 
> is that a me problem?

It works for me, on NixOS 25.05 with GNOME:

```
$ ./result/bin/wireshark
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
[...GUI is open...]
[...I close the GUI here....]
 ** (wireshark:813850) 09:19:06.477022 [GUI WARNING] -- QObject::disconnect: wildcard call disconnects from destroyed signal of QStackedWidget::mainStack
$ echo $?
0
```
