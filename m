From: "not-a-cowfr" <not-a-cowfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Tue, 17 Nov 2026 05:00:38 +0000
Message-ID: <578910.c6938934503@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-6938934503
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can also confirm

i was using only
```
lockdown=integrity
```
and updated my nixpkgs commit which broke my system aswell
fixed by removing the kernel param ofc but a better solution would be preferred
