From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/odoo: disable the database manager by default
Date: Fri, 30 Jan 2026 20:03:13 +0000
Message-ID: <485310.c3825497207@nixpkgs.nixlore.dev>
In-Reply-To: <485310@nixpkgs.nixlore.dev>
References: <485310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485310#issuecomment-3825497207
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


https://www.odoo.com/documentation/master/administration/on_premise/deploy.html#database-manager-security

>Warning

>It is strongly recommended to disable the Database Manager for any internet-facing system! It is meant as a development/demo tool, to make it easy to quickly create and manage databases. It is not designed for use in production, and may even expose dangerous features to attackers. It is also not designed to handle large databases, and may trigger memory limits.

>On production systems, database management operations should always be performed by the system administrator, including provisioning of new databases and automated backups.
