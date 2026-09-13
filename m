From: "screwys" <screwys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufin: 0.13.1 -> 0.15.3
Date: Sun, 13 Sep 2026 10:32:33 +0000
Message-ID: <561497.rc3999384021@nixpkgs.nixlore.dev>
In-Reply-To: <561497.rc3999358507@nixpkgs.nixlore.dev>
References: <561497@nixpkgs.nixlore.dev> <561497.rc3999358507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561497#discussion_r3999384021
X-GitHub-Login: screwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -218,6 +196,9 @@
> 
>  - All databases of the MySQL family – `mysql`, `mariadb` and `percona` – now provide a client-only package `client` sub-attribute. Use the `<dbname>.client` package if the server components are not needed. The main package continues to ship the client binaries as well.
> 
> +- `rufin` has been updated to 0.15.3.
> +  This release brings multiple new sources and a major change to how Rufin playback operates: playback and queue no longer belong to the current source but to Rufin.

okay, I thought it was more of a common practice
