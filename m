From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 22:24:26 +0000
Message-ID: <504873.c4158532005@nixpkgs.nixlore.dev>
In-Reply-To: <504873@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#issuecomment-4158532005
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `programs.jai-jail.enable = true` to try this out, but it doesn’t work:

```console
$ jai ls
jai: Ignoring user jai because uid is 0, home dir is not "/", or
GECOS field is not "JAI sandbox untrusted user"
jai: setns(mnt:[4026531832], CLONE_NEWNS): Operation not permitted
```
