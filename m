From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: bloodhound-ce
Date: Sat, 11 Oct 2025 08:43:28 +0000
Message-ID: <427939.c3393071843@nixpkgs.nixlore.dev>
In-Reply-To: <427939@nixpkgs.nixlore.dev>
References: <427939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427939#issuecomment-3393071843
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it built

```bash
[nix-shell:/nix/store/sdr07bxk8j0f5w4921d0g8jvkx10x2rz-bloodhound-ce-8.2.0/bin]$ ./bloodhound 
{"time":"2025-10-11T10:42:58.617321966+02:00","level":"INFO","message":"No configuration file found at /etc/bhapi/bhapi.json. Returning defaults."}
{"time":"2025-10-11T10:42:58.61744047+02:00","level":"INFO","message":"Logging configured","log_level":"INFO"}
{"time":"2025-10-11T10:42:58.618618408+02:00","level":"ERROR","message":"failed to initialize database, got error failed to connect to `user= database=`: /var/run/postgresql/.s.PGSQL.5432 (/var/run/postgresql): server error: FATAL: no PostgreSQL user name specified in startup packet (SQLSTATE 28000)"}
{"time":"2025-10-11T10:42:58.618636918+02:00","level":"ERROR","message":"Failed starting the server: failed to connect to databases: error while attempting to create database connection: failed to connect to `user= database=`: /var/run/postgresql/.s.PGSQL.5432 (/var/run/postgresql): server error: FATAL: no PostgreSQL user name specified in startup packet (SQLSTATE 28000)"}
```

My wrapper needs some more work but it seems like it is running.
