From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: 2.4.0.1 -> 2.4.1.0
Date: Fri, 30 Oct 2026 07:09:54 +0000
Message-ID: <580581.c6517099189@nixpkgs.nixlore.dev>
In-Reply-To: <580581@nixpkgs.nixlore.dev>
References: <580581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580581#issuecomment-6517099189
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add a changelog about the database change preventing a downgrade ?

> This release updates the local database from version 19 to version 22 and the sync database to version 1. Version 2.4.0.1 cannot open the newer databases. To go back to 2.4.0.1, downgrade the databases with the DatabaseTool downgrade command first. Its default target versions now match 2.4.0.1, so no version options are needed.
