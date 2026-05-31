From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zenoh packages: 1.4.0 -> 1.9.0
Date: Sun, 31 May 2026 00:14:35 +0000
Message-ID: <525450.c4585233436@nixpkgs.nixlore.dev>
In-Reply-To: <525450@nixpkgs.nixlore.dev>
References: <525450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525450#issuecomment-4585233436
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails like this:
```
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 6, in <module>
       > !!!     client.succeed(f"curl router:8000/{be}/test | grep hello")
       > !!! 
       > !!! RequestedAssertionFailed: command `curl router:8000/fs/test | grep hello` failed (exit code 1)
```
