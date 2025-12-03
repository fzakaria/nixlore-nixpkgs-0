From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-fastcom-exporter: init module
Date: Wed, 03 Dec 2025 22:26:17 +0000
Message-ID: <467350.c3609106976@nixpkgs.nixlore.dev>
In-Reply-To: <467350@nixpkgs.nixlore.dev>
References: <467350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467350#issuecomment-3609106976
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@prometheus:~]# nixos-version
26.05.20251203.eebbe9a (Yarara)

[root@prometheus:~]# systemctl status prometheus-fastcom-exporter.service
● prometheus-fastcom-exporter.service
     Loaded: loaded (/etc/systemd/system/prometheus-fastcom-exporter.service; enabled; preset: ignored)
     Active: active (running) since Wed 2025-12-03 02:18:55 -03; 3min 53s ago
 Invocation: aba6b0796f9a4970bc05c0c5c2b572e7
   Main PID: 1371 (fastcom-exporte)
         IO: 0B read, 0B written
      Tasks: 9 (limit: 37714)
     Memory: 8.6M (peak: 14.2M)
        CPU: 2.594s
     CGroup: /system.slice/prometheus-fastcom-exporter.service
             └─1371 /nix/store/cf279ynp8p1bna0flyflnbd7i1fsx33z-prometheus-fastcom-exporter-1.3.3/bin/fastcom-exporter --bind 0.0.0.0:9877 --refresh.interval 30m

Dec 03 19:18:55 prometheus systemd[1]: Started prometheus-fastcom-exporter.service.
Dec 03 19:18:55 prometheus fastcom-exporter[1371]: 7:18PM INF starting fastcom-exporter 1.3.3
Dec 03 19:18:55 prometheus fastcom-exporter[1371]: 7:18PM INF listening on 0.0.0.0:9877
```
