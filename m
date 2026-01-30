From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Fri, 30 Jan 2026 05:11:15 +0000
Message-ID: <485220.c3821838479@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-3821838479
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is a nightmare:
```
|----------|----------|-------|--------|
| ovmf     | qemu     | hvf   | works? |
|----------|----------|-------|--------|
| unstable | unstable | on    | false  |
| unstable | unstable | off   | false  |
| stable   | unstable | on    | false  |
| stable   | unstable | off   | true   |
| 25.11    | 25.11    | on    | false  |
| 25.11    | 25.11    | off   | true   |
| 25.05    | unstable | on    | true   |
| 25.05    | unstable | off   | true   |
|----------|----------|-------|--------|


```
