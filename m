From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 dependencies
Date: Thu, 07 Aug 2025 14:13:16 +0000
Message-ID: <431471.c3164379596@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471#issuecomment-3164379596
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freerdp package contains all of:

```
freerdp-proxy
freerdp-shadow-cli
sdl2-freerdp
sdl3-freerdp
sfreerdp
sfreerdp-server
winpr-hash
winpr-makecert
wlfreerdp
xfreerdp
```

We could start splitting it up, but it might be difficult to deal with the dependencies.
