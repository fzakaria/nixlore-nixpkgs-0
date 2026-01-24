From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brotab: brotab native messaging is stored in the wrong directory
Date: Sat, 24 Jan 2026 17:28:09 +0000
Message-ID: <483303.c3795180547@nixpkgs.nixlore.dev>
In-Reply-To: <483303@nixpkgs.nixlore.dev>
References: <483303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483303#issuecomment-3795180547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upon further inspection most of the file is wrong...

What is wrong with the file exactly? Do you mean the fact it refers to a `$PWD/brotab_mediator.py` file? Or is there something else? This extension works for me with the following, manually written IIRC `~/.mozilla/native-messaging-hosts/brotab_mediator.json`:

```json
{
  "name": "brotab_mediator",
  "description": "This mediator exposes interface over TCP to control browser's tabs",
  "path": "/run/current-system/sw/bin/bt_mediator",
  "type": "stdio",
  "allowed_extensions": [ "brotab_mediator@example.org" ]
}
```
