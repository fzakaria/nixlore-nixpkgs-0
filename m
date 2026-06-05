From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Fri, 05 Jun 2026 21:27:38 +0000
Message-ID: <504873.c4635656514@nixpkgs.nixlore.dev>
In-Reply-To: <504873@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#issuecomment-4635656514
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this odd output in the build log:

```
checking For systemd version... ./configure: line 3749: systemd-sysusers: command not found

./configure: line 3753: test: : integer expected
```

Should `systemd` be a build input?
