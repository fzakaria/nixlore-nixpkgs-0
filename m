From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Thu, 25 Jun 2026 16:59:48 +0000
Message-ID: <534312.c4802160373@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#issuecomment-4802160373
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might need  `USE_AI` to match official binaries (and get AI masking tools)
```
cmakeFlags = [
    "-DBUILD_USERMANUAL=False"
    "-DUSE_AI"
]
```
