From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Thu, 30 Oct 2025 02:32:36 +0000
Message-ID: <445289.c3465893338@nixpkgs.nixlore.dev>
In-Reply-To: <445289@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#issuecomment-3465893338
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw @domcyrus I found the environment "missing" variables, in case you are curious 😁

```
  env = {
    LIBBPF_SYS_LIBRARY_PATH = "${libbpf}/lib";
    LIBBPF_SYS_INCLUDE_PATH = "${libbpf}/include";
  };
```
https://github.com/NixOS/nixpkgs/pull/445289/files#diff-e3ceecb7f4c3c63f8ee1db63ce16e4e3fda014c1a1fa37df06fa759820ede444R44-R48
