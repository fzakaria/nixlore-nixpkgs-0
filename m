From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-console: add riscv64-linux support
Date: Wed, 09 Dec 2026 10:18:47 +0000
Message-ID: <599775.c7547783124@nixpkgs.nixlore.dev>
In-Reply-To: <599775@nixpkgs.nixlore.dev>
References: <599775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599775#issuecomment-7547783124
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version :
```
gremlin-console --version
Dec 09, 2026 10:17:52 AM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
gremlin 3.8.2

 gremlin-server --version
Configuration file not found.
Usage: /nix/store/czkfx9p04pi0c02v6a5lj177d77s0q2g-gremlin-server-3.7.0/opt/bin/gremlin-server {start|stop|restart|status|console|install <group> <artifact> <version>|<conf file>}

    start        Start the server in the background using conf/gremlin-server.yaml as the
                 default configuration file
    stop         Stop the server
    restart      Stop and start the server
    status       Check if the server is running
    console      Start the server in the foreground using conf/gremlin-server.yaml as the
                 default configuration file
    install      Install dependencies

If using a custom YAML configuration file then specify it as the only argument for Gremlin
Server to run in the foreground or specify it via the GREMLIN_YAML environment variable.
```
