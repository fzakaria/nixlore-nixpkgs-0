From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Thu, 01 Oct 2026 20:41:39 +0000
Message-ID: <569145.c5940152899@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-5940152899
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rpcs3` builds on my machine twice. Looking the logs, the failure seems to be related to your setup and GitHub:
```
fatal: could not read Username for 'https://github.com': No such device or address
```

Did you add your SSH key to your account?
