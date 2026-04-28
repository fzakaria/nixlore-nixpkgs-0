From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider enabling RANDOMIZE_KSTACK_OFFSET_DEFAULT in default kernel config
Date: Tue, 28 Apr 2026 19:26:36 +0000
Message-ID: <514514.c4338407002@nixpkgs.nixlore.dev>
In-Reply-To: <514514@nixpkgs.nixlore.dev>
References: <514514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514514#issuecomment-4338407002
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 7.1 fixes the AArch64 perf issues so could condition on version & arch.

- https://github.com/torvalds/linux/commit/a96ef5848cb096226bf6aff31a90d8b136d99b71
- https://github.com/torvalds/linux/commit/37beb42560165869838e7d91724f3e629db64129
