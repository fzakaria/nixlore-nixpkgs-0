From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 26 Jan 2026 22:49:12 +0000
Message-ID: <484191.c3802128833@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3802128833
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I get `¤` instead of `€`
>
> Maybe this is a font issue? Could you share your `console.font`?

See from above:
>  I can rule out font issues as I have successfully configured Lat2-Terminus16 and can see € symbols printed (e.g. when I cat a file containing €).

`console.font` is set to `console.font = "Lat2-Terminus16";` and my `/etc/vconsole.conf` contains the following
```
[~] <> * cat /etc/vconsole.conf
KEYMAP=de-latin1
FONT=Lat2-Terminus16
```
