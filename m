From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_radio-active_2.9.1_=E2=86=92_4.0.2?=
Date: Sat, 15 Aug 2026 02:58:20 +0000
Message-ID: <551764.c5300204157@nixpkgs.nixlore.dev>
In-Reply-To: <551764@nixpkgs.nixlore.dev>
References: <551764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551764#issuecomment-5300204157
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@S0AndS0](https://github.com/S0AndS0) even though the maintainer didn't merge your PR [dpnkrpl/radio-active#124](https://github.com/dpnkrpl/radio-active/pull/124), he released a version with your fixes [dpnkrpl/radio-active#129](https://github.com/dpnkrpl/radio-active/pull/129). So that's one issue less though I don't understand why the upstream maintainer works like that

🤷 eh, I figure it's their project and they can do what they want with changes I submit

At this point I'm spotting import errors after a recent rebuild;
```
  File "/nix/store/2ijj6gc79wq28nbhcdx7ylljcy7dblb0-python3.14-pyradios-1.0.2/lib/python3.14/site-packages/pyradios/radios.py", line 6, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
... and haven't made the time to be annoyed enough to investigate a fix

I do, however, have vague memories of looking at the `shazamio` repo caught hints they had fixed whatever was broken, but, that too I've yet to make time to investigate further
