From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Tue, 06 Oct 2026 18:34:20 +0000
Message-ID: <504118.c6022919098@nixpkgs.nixlore.dev>
In-Reply-To: <504118@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#issuecomment-6022919098
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we set a default in the wrapper to make it easier to use or adjust the code?

It's just an option when running the binary: `--db_dir ./db`.

The help says
```
  --db_dir METAPHLAN_DB
                        Folder containing the MetaPhlAn database. You can specify the location by exporting the DEFAULT_DB_FOLDER variable in
 the shell (old --bowtie2db option).[default /nix/store/583lhkxl5rwkppayiwg88341rl3dpbvr-metaphlan-4.2.4/lib/python3.13/site-packages/metaphl
an/metaphlan_databases]
```

So do you mean to export DEFAULT_DB_FOLDER? But to what value do we set it? To the current directory?
