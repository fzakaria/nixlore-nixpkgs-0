From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 23 Oct 2025 21:28:48 +0000
Message-ID: <445078.c3439286465@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3439286465
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, somehow lib3mf headers are not installed anymore.
Compared to a previous version where they were installed:
```
- cmake: 4.1.1 -> 4.1.2
- openssl: 3.5.2 -> 3.6.0
- util-linux-minimal: 2.41.1 -> 2.41.2
- python3-minimal: 3.13.7 -> 3.13.8
- libunistring: 1.3 -> 1.4
- coreutils: 9.7 -> 9.8
- go: 1.25.1 -> 1.25.2
- libxml2 2.14.6 -> 2.15.0
- python3.13-pytest: 8.4.1 -> 8.4.2
- python3.13-typing-extensions: 4.14.1 -> 4.14.2
```

Anyways, I guess I'll just fix it.
