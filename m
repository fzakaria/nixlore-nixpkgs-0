From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_25-ea: init at 25-ea-32
Date: Mon, 11 Aug 2025 23:47:18 +0000
Message-ID: <430508.c3177221344@nixpkgs.nixlore.dev>
In-Reply-To: <430508@nixpkgs.nixlore.dev>
References: <430508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430508#issuecomment-3177221344
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change:

```
autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1.18.0" ];
```

to

```
autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1" ];
```

and now I have removed the wildcard, I had there temporarily.

I've also rebased and squashed.
