From: "Zuruuh" <Zuruuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: include the `tokenizer` extension
Date: Mon, 21 Jul 2025 09:09:33 +0000
Message-ID: <427092.c3095827856@nixpkgs.nixlore.dev>
In-Reply-To: <427092@nixpkgs.nixlore.dev>
References: <427092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427092#issuecomment-3095827856
X-GitHub-Login: Zuruuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can but even in an empty directory the `index:build` command can take ~5 seconds to run.

```
$ phpactor index:build
Building job...done
Building index:

 609/609 [============================] 100% 5 secs/5 secs 61/1,611 mb

Done in 5.75 seconds using 60,817,408b of memory
```

Do you think it's acceptable ? If yes, for the implementation should I just replace the `--version` string with `index:build` ?
