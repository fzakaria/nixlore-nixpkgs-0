From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Sun, 11 Jan 2026 17:20:56 +0000
Message-ID: <478145.c3735098550@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-3735098550
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


if anyone didn't figure that out, a simple overlay with 
```
   jackett = prev.jackett.overrideAttrs (_oldAttrs: {
      doCheck = false;
    });
```
is a useful workaround.
