From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Mon, 04 Aug 2025 09:39:55 +0000
Message-ID: <430719.c3149840209@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3149840209
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you provide more logs? I see the same output in my system and don't have this issue.

```
$ journalctl -b 0 | grep 'setuid failed: Operation not permitted'
Aug 03 17:29:46 indra cosmic-greeter[18696]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 03 18:27:54 indra cosmic-greeter[31702]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 04 12:55:52 indra cosmic-greeter[51402]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 04 14:05:18 indra cosmic-greeter[65192]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 04 14:58:29 indra cosmic-greeter[74040]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted

$ journalctl -b 0 -e | grep 'setuid failed: Operation not permitted'
Aug 04 12:55:52 indra cosmic-greeter[51402]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 04 14:05:18 indra cosmic-greeter[65192]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
Aug 04 14:58:29 indra cosmic-greeter[74040]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
```
