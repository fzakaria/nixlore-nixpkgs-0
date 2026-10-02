From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outline: 1.9.2 -> 1.10.1
Date: Fri, 02 Oct 2026 18:57:58 +0000
Message-ID: <560279.c5959329973@nixpkgs.nixlore.dev>
In-Reply-To: <560279@nixpkgs.nixlore.dev>
References: <560279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560279#issuecomment-5959329973
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build failure for src after this update:
```
structuredAttrs is enabled

trying https://github.com/outline/outline/archive/v1.10.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0                              0
100  4.35M   0  4.35M   0      0  3.10M      0           00:01          4.35M
100  5.36M   0  5.36M   0      0  3.55M      0           00:01          4.35M
100  5.36M   0  5.36M   0      0  3.55M      0           00:01          4.35M
100  5.36M   0  5.36M   0      0  3.55M      0           00:01          4.35M
unpacking source archive /build/download.tar.gz
patching file .yarnrc.yml
Hunk #1 FAILED at 12.
1 out of 1 hunk FAILED -- saving rejects to file .yarnrc.yml.rej
patching file yarn.lock
Hunk #1 succeeded at 2 with fuzz 1.
```
