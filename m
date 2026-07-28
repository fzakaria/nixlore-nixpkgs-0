From: "i-like-noodles" <i-like-noodles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.systemd-python: Unable to read from journald since `buildInputs` change
Date: Tue, 28 Jul 2026 19:36:11 +0000
Message-ID: <546650.c5108825500@nixpkgs.nixlore.dev>
In-Reply-To: <546650@nixpkgs.nixlore.dev>
References: <546650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546650#issuecomment-5108825500
X-GitHub-Login: i-like-noodles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one also affects fail2ban which uses the python systemd library. Running `fail2ban-regex systemd-journal nginx-forbidden`

Before:
```
Lines: 20950 lines, 0 ignored, 18754 matched, 2196 missed
```
After:
```
Lines: 0 lines, 0 ignored, 0 matched, 0 missed
```
