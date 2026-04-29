From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] questdb: 9.3.2 -> 9.3.5
Date: Wed, 29 Apr 2026 13:37:37 +0000
Message-ID: <494126.r4197440723@nixpkgs.nixlore.dev>
In-Reply-To: <494126@nixpkgs.nixlore.dev>
References: <494126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494126#pullrequestreview-4197440723
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built locally - seems to be working:

```
JAVA: /nix/store/6bbalhaqa8nvlsrfg2wc5yi7a2xc3971-openjdk-headless-17.0.18+8/bin/java
Created QuestDB ROOT directory: /home/mrcjk/.questdb

     ___                  _   ____  ____
    / _ \ _   _  ___  ___| |_|  _ \| __ )
   | | | | | | |/ _ \/ __| __| | | |  _ \
   | |_| | |_| |  __/\__ \ |_| |_| | |_) |
    \__\_\\__,_|\___||___/\__|____/|____/
                        www.questdb.io

    Web Console URL                 ILP Client Connection String

    http://172.17.0.1:9000          http::addr=172.17.0.1:9000;
    http://192.168.1.241:9000       http::addr=192.168.1.241:9000;
    http://127.0.0.1:9000           http::addr=127.0.0.1:9000;

QuestDB configuration files are in /home/mrcjk/.questdb/conf
```

```
./result/bin/questdb.sh status
PID: 161201
```

```
./result/bin/questdb.sh stop
Stopping 161201
Stopped 161201
```

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
