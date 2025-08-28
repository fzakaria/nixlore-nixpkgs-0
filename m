From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/traccar: Fails to start due to Read-only file system
Date: Thu, 28 Aug 2025 13:08:53 +0000
Message-ID: <437817.c3233442290@nixpkgs.nixlore.dev>
In-Reply-To: <437817@nixpkgs.nixlore.dev>
References: <437817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437817#issuecomment-3233442290
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full logs:
```
Aug 28 15:06:36 traccar systemd[1]: Starting Traccar...
Aug 28 15:06:36 traccar systemd[1]: Started Traccar.
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Operating system name: Linux version: 6.16.0 architecture: amd64
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Java runtime name: OpenJDK 64-Bit Server VM vendor: Oracle Corporation version: 21.0.7+6-nixos
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Memory limit heap: 7948mb non-heap: 0mb
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Character encoding: UTF-8
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Version: 6.9.0
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: Starting server...
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: HikariPool-1 - Starting...
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: HikariPool-1 - Added connection conn0: url=jdbc:h2:/var/lib/traccar/traccar user=SA
Aug 28 15:06:37 traccar traccar[513]: 2025-08-28 13:06:37  INFO: HikariPool-1 - Start completed.
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Set default schema name to PUBLIC
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Successfully acquired change log lock
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Clearing database change log checksums for database h2
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Successfully released change log lock
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Command execution complete
Aug 28 15:06:38 traccar traccar[513]: 2025-08-28 13:06:38  INFO: Reading from PUBLIC.DATABASECHANGELOG
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Reading from PUBLIC.DATABASECHANGELOG
Aug 28 15:06:39 traccar traccar[513]: Database is up to date, no changesets to execute
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Reading from PUBLIC.DATABASECHANGELOG
Aug 28 15:06:39 traccar traccar[513]: UPDATE SUMMARY
Aug 28 15:06:39 traccar traccar[513]: Run:                          0
Aug 28 15:06:39 traccar traccar[513]: Previously run:              28
Aug 28 15:06:39 traccar traccar[513]: Filtered out:                 0
Aug 28 15:06:39 traccar traccar[513]: -------------------------------
Aug 28 15:06:39 traccar traccar[513]: Total change sets:           28
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: UPDATE SUMMARY
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Run:                          0
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Previously run:              28
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Filtered out:                 0
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: -------------------------------
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Total change sets:           28
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Update summary generated
Aug 28 15:06:39 traccar traccar[513]: 2025-08-28 13:06:39  INFO: Command execution complete
Aug 28 15:06:40 traccar traccar[513]: 2025-08-28 13:06:40 ERROR: Main method error - /nix/store/dxl6vlj9vwsj4ckzf44sn4hkblcysjds-traccar-6.9.0/./override: Read-only file system - FileSystemException (... < WebServer:140 < *:95 < MainModule:202 < <gener:-1 < *:-1 < ... < Main:125 < ...)
```
