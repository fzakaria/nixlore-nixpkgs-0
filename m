From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: fix build by pinning nodejs to nodejs_22
Date: Sat, 17 Jan 2026 07:28:35 +0000
Message-ID: <480896.c3762846470@nixpkgs.nixlore.dev>
In-Reply-To: <480896@nixpkgs.nixlore.dev>
References: <480896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480896#issuecomment-3762846470
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on x86_64-linux:

```
> V8::engine_info()
$version
[1] "12.4.254.21-node.33"

$numeric_version
[1] ‘12.4.254.21’
```

will also test on darwin.
